---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure batch inference for Distributed Inference with llm-d on managed Kubernetes {#llmd-configuring-batch-inference-on-xks}

You can deploy and configure the batch inference subsystem for Distributed Inference with llm-d to enable asynchronous batch job submission on shared GPU infrastructure. The batch gateway operator manages the batch gateway components and is deployed separately on managed Kubernetes clusters.

## Prerequisites

-   Distributed Inference with llm-d is deployed and you have configured the inference gateway.

    The Endpoint Picker \(EPP\) must be configured with `InferenceObjective` priorities to enforce flow control between interactive and batch traffic.

-   You have cluster administrator access.
-   You have installed `kubectl` 1.33\+ and configured access to your cluster.
-   Optional: You have installed Kuadrant on your cluster if you want gateway-level authentication, authorization, and rate limiting for the batch API.

    Kuadrant is not required for the batch inference subsystem to function. The `AuthPolicy` and `RateLimitPolicy` steps in this procedure depend on Kuadrant; skip those steps if you do not install it, and enforce equivalent access controls through another mechanism. Flow control between interactive and batch traffic is handled separately by the Endpoint Picker \(EPP\) and does not depend on Kuadrant. If you want to use Kuadrant and it is not included in your Red Hat AI Inference installation, install it separately. For more information, see [Installing Kuadrant on Kubernetes](https://docs.kuadrant.io/latest/kuadrant-operator/doc/install/install-kubernetes/).

-   You have a Redis or Valkey instance available for job queuing.

    In disconnected environments, deploy Redis or Valkey on the local cluster.

-   You have a PostgreSQL instance available for batch metadata storage.

    In disconnected environments, deploy PostgreSQL on the local cluster.

-   You have S3-compatible storage, such as AWS S3, MinIO, or Ceph, available for batch input and output files.

    In disconnected environments, deploy MinIO or another S3-compatible storage service on the local cluster.


## Procedure

1.  Patch the `inference-gateway` to allow HTTPRoutes from labeled namespaces.

    By default, the Red Hat AI Inference `inference-gateway` only allows HTTPRoutes from the `redhat-ods-applications` namespace. Batch gateway routes originate from a separate namespace, so you must change the gateway to accept routes from namespaces labeled with `llm-d.ai/gateway-route=true`.

    ```terminal
    $ LISTENER_COUNT=$(kubectl get gateway inference-gateway -n redhat-ods-applications \
        -o jsonpath='{.spec.listeners}' | jq length)
    PATCH="["
    for i in $(seq 0 $((LISTENER_COUNT - 1))); do
        [ "$i" -gt 0 ] && PATCH="${PATCH},"
        PATCH="${PATCH}{\"op\":\"replace\",\"path\":\"/spec/listeners/$i/allowedRoutes/namespaces/from\",\"value\":\"Selector\"}"
        PATCH="${PATCH},{\"op\":\"add\",\"path\":\"/spec/listeners/$i/allowedRoutes/namespaces/selector\",\"value\":{\"matchLabels\":{\"llm-d.ai/gateway-route\":\"true\"}}}"
    done
    PATCH="${PATCH}]"
    kubectl patch gateway inference-gateway -n redhat-ods-applications --type='json' -p="${PATCH}"
    ```

    !!! important
        Only namespaces with the `llm-d.ai/gateway-route: "true"` label can attach HTTPRoutes to the `inference-gateway` after this patch. If the Red Hat AI Inference cloud-manager reconciles the gateway back to `Same`, you may need to disable gateway management or use a separate gateway for batch traffic.

2.  Install the batch-gateway operator.

    On managed Kubernetes clusters, the batch-gateway operator is not deployed by the Red Hat AI Inference Helm chart. Install the operator by using the `rhoai` kustomize overlay:

    ```terminal
    $ kubectl apply -k "https://github.com/opendatahub-io/llm-d-batch-gateway-operator/config/overlays/rhoai?ref=main"
    ```

    Wait for the operator deployment to become available:

    ```terminal
    $ kubectl rollout status deploy/llm-d-batch-gateway-operator -n redhat-ods-applications --timeout=120s
    ```

3.  Verify that the batch-gateway operator is deployed and the CRD is registered:

    ```terminal
    $ kubectl get pods -n redhat-ods-applications -l app.kubernetes.io/name=llm-d-batch-gateway-operator
    ```

    ```terminal
    $ kubectl get crd | grep llmbatchgateway
    ```

    Expected output shows the operator pod in `Running` status and the `llmbatchgateways.batch.llm-d.ai` CRD registered.

4.  Create a `ConfigMap` to mount the Red Hat AI Inference CA bundle on the internal gateway, and then create the internal ClusterIP gateway for batch processor inference routing.

    The batch processor routes inference requests through this internal gateway to enforce model-level authorization while bypassing per-user token rate limits on the external gateway. Model workloads use TLS, so the internal gateway’s Envoy proxy requires the CA bundle for certificate validation.

    Save the following YAML to a file named `batch-internal-gateway-config.yaml`:

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: batch-internal-gateway-config
      namespace: redhat-ods-applications
    data:
      deployment: |
        spec:
          template:
            spec:
              volumes:
              - name: rhai-ca-bundle
                configMap:
                  name: rhai-ca-bundle
              containers:
              - name: istio-proxy
                volumeMounts:
                - name: rhai-ca-bundle
                  mountPath: /var/run/secrets/rhai
                  readOnly: true
    ```

    Apply the ConfigMap:

    ```terminal
    $ kubectl apply -f batch-internal-gateway-config.yaml
    ```

    Save the following YAML to a file named `batch-internal-gateway.yaml`:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: Gateway
    metadata:
      name: batch-internal-gateway
      namespace: redhat-ods-applications
      annotations:
        networking.istio.io/service-type: ClusterIP
    spec:
      gatewayClassName: istio
      infrastructure:
        parametersRef:
          group: ""
          kind: ConfigMap
          name: batch-internal-gateway-config
      listeners:
      - name: http
        port: 80
        protocol: HTTP
        allowedRoutes:
          namespaces:
            from: Selector
            selector:
              matchLabels:
                llm-d.ai/gateway-route: "true"
    ```

    Apply the Gateway custom resource \(CR\):

    ```terminal
    $ kubectl apply -f batch-internal-gateway.yaml
    ```

    Wait for the gateway to be programmed:

    ```terminal
    $ kubectl wait --for=condition=Programmed --timeout=300s \
        -n redhat-ods-applications gateway/batch-internal-gateway
    ```

    !!! important
        The `networking.istio.io/service-type: ClusterIP` annotation ensures the gateway is not externally accessible. The internal gateway uses HTTP only because TLS to the model workload is handled by the Istio DestinationRule, which originates TLS to the backend by using the Red Hat AI Inference CA bundle.

5.  Label the namespace where your `LLMInferenceService` is deployed to allow the internal gateway to accept routes from it:

    ```terminal
    $ kubectl label namespace <llmisvc_namespace> llm-d.ai/gateway-route=true --overwrite
    ```

    where:

    `<llmisvc_namespace>`
    :   Specifies the namespace where the `LLMInferenceService` is deployed.

6.  Create an `HTTPRoute` CR to route batch processor inference requests to the model server through the internal gateway.

    The batch processor rewrites the request path to match the model server’s API and includes the user’s original authentication token.

    Discover the `InferencePool` name created by the `LLMInferenceService`:

    ```terminal
    $ POOL_NAME=$(kubectl get inferencepool -n <llmisvc_namespace> -o json | \
        jq -r --arg owner "<llmisvc_name>" \
        '.items[] | select(.metadata.ownerReferences[]?.name == $owner) | .metadata.name' | head -1)
    ```

    Save the following YAML to a file named `batch-llm-route.yaml`:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: HTTPRoute
    metadata:
      name: batch-llm-route
      namespace: <llmisvc_namespace>
    spec:
      parentRefs:
      - name: batch-internal-gateway
        namespace: redhat-ods-applications
      rules:
      - matches:
        - path:
            type: PathPrefix
            value: /<llmisvc_namespace>/<llmisvc_name>/v1/chat/completions
        filters:
        - type: URLRewrite
          urlRewrite:
            path:
              type: ReplacePrefixMatch
              replacePrefixMatch: /v1/chat/completions
        backendRefs:
        - group: inference.networking.x-k8s.io
          kind: InferencePool
          name: <inference_pool_name>
      - matches:
        - path:
            type: PathPrefix
            value: /<llmisvc_namespace>/<llmisvc_name>/v1/completions
        filters:
        - type: URLRewrite
          urlRewrite:
            path:
              type: ReplacePrefixMatch
              replacePrefixMatch: /v1/completions
        backendRefs:
        - group: inference.networking.x-k8s.io
          kind: InferencePool
          name: <inference_pool_name>
    ```

    where:

    `<llmisvc_namespace>`
    :   Specifies the namespace where the `LLMInferenceService` is deployed.

    `<llmisvc_name>`
    :   Specifies the name of the `LLMInferenceService` resource.

    `<inference_pool_name>`
    :   Specifies the name of the `InferencePool` resource created by the `LLMInferenceService`. Use the value returned by the `jq` command in the previous step.

    Apply the HTTPRoute CR:

    ```terminal
    $ kubectl apply -f batch-llm-route.yaml
    ```

7.  Optional: Create an `AuthPolicy` CR for the `batch-llm-route` to enforce model-level authorization:

    This step requires Kuadrant. If you did not install Kuadrant, skip this step and enforce model-level authorization on the internal gateway through another mechanism.

    Save the following YAML to a file named `batch-llm-authpolicy.yaml`:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: AuthPolicy
    metadata:
      name: batch-llm-route-auth
      namespace: <llmisvc_namespace>
    spec:
      targetRef:
        group: gateway.networking.k8s.io
        kind: HTTPRoute
        name: batch-llm-route
      rules:
        authentication:
          kubernetes-user:
            kubernetesTokenReview:
              audiences:
              - https://kubernetes.default.svc
        authorization:
          model-access:
            kubernetesSubjectAccessReview:
              user:
                expression: auth.identity.user.username
              authorizationGroups:
                expression: auth.identity.user.groups
              resourceAttributes:
                group:
                  value: serving.kserve.io
                resource:
                  value: llminferenceservices
                namespace:
                  expression: request.path.split("/")[1]
                name:
                  expression: request.path.split("/")[2]
                verb:
                  value: get
    ```

    Apply the `AuthPolicy` CR:

    ```terminal
    $ kubectl apply -f batch-llm-authpolicy.yaml
    ```

    The `AuthPolicy` validates the user’s Kubernetes token and checks whether the user has permission to `get` the specific `LLMInferenceService` resource by using `SubjectAccessReview`. No `TokenRateLimitPolicy` is applied to the internal gateway routes because batch inference requests are exempt from per-user token rate limits.

8.  Create a Kubernetes Secret with connection details for Redis, PostgreSQL, and S3-compatible storage.

    Save the following YAML to a file named `batch-gateway-secrets.yaml`:

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: batch-gateway-secrets
      namespace: <batch_gateway_namespace>
    type: Opaque
    stringData:
      redis-url: "redis://<redis_host>:<redis_port>/0"
      postgresql-url: "postgresql://<db_user>:<db_password>@<db_host>:<db_port>/<db_name>?sslmode=disable"
      s3-secret-access-key: "<s3_secret_key>"
    ```

    where:

    `<batch_gateway_namespace>`
    :   Specifies the namespace for the batch gateway deployment.

    `<redis_host>`
    :   Specifies the hostname or IP address of the Redis or Valkey instance.

    `<redis_port>`
    :   Specifies the port number of the Redis or Valkey instance, default 6379.

    `<db_user>`
    :   Specifies the PostgreSQL username.

    `<db_password>`
    :   Specifies the PostgreSQL password.

    `<db_host>`
    :   Specifies the hostname or IP address of the PostgreSQL instance.

    `<db_port>`
    :   Specifies the port number of the PostgreSQL instance, default 5432.

    `<db_name>`
    :   Specifies the name of the PostgreSQL database for batch metadata.

    `<s3_secret_key>`
    :   Specifies the secret access key for S3-compatible storage.

    !!! note
        S3 configuration settings such as region, endpoint, access key ID, and bucket name are non-sensitive and are configured in the `LLMBatchGateway` custom resource, not in this secret. Only the S3 secret access key belongs in the secret.

    Apply the `Secret` CR:

    ```terminal
    $ kubectl apply -f batch-gateway-secrets.yaml
    ```

9.  Deploy infrastructure dependencies for the batch gateway.

    The batch gateway requires Redis or Valkey for job queuing, PostgreSQL for metadata storage, and S3-compatible storage for batch files. Deploy these services before creating the `LLMBatchGateway` custom resource.

    For production deployments, use managed services or deploy these components with appropriate persistence, backups, and high availability. For development or testing environments, you can deploy minimal instances by using Helm charts or Kubernetes manifests.

    !!! note
        For example deployment manifests for Redis, PostgreSQL, and MinIO, see the [batch gateway xKS deployment guide](https://github.com/opendatahub-io/batch-gateway/tree/main/docs/guides/deploy-xks.md).

10. Create the batch gateway namespace and label it for gateway route access:

    ```terminal
    $ kubectl create namespace <batch_gateway_namespace>
    $ kubectl label namespace <batch_gateway_namespace> llm-d.ai/gateway-route=true --overwrite
    ```

    where:

    `<batch_gateway_namespace>`
    :   Specifies the namespace for the batch gateway deployment.

11. Discover the internal gateway service name and create an `LLMBatchGateway` CR to deploy the batch gateway components.

    Find the ClusterIP service created by the internal gateway:

    ```terminal
    $ kubectl get svc -n redhat-ods-applications \
        -l "gateway.networking.k8s.io/gateway-name=batch-internal-gateway" \
        -o jsonpath='{.items[0].metadata.name}'
    ```

    Use the returned service name in the `globalInferenceGateway.url` field below.

    Save the following YAML to a file named `llm-batch-gateway.yaml`:

    ```yaml
    apiVersion: batch.llm-d.ai/v1alpha1
    kind: LLMBatchGateway
    metadata:
      name: batch-gateway
      namespace: <batch_gateway_namespace>
    spec:
      secretRef:
        name: batch-gateway-secrets
      dbBackend: postgresql
      fileStorage:
        s3:
          region: <s3_region>
          endpoint: <s3_endpoint>
          accessKeyId: <s3_access_key_id>
          bucket: <s3_bucket_name>
          usePathStyle: true
          autoCreateBucket: true
      apiServer:
        replicas: 1
        config:
          batchAPI:
            passThroughHeaders:
            - Authorization
      processor:
        replicas: 1
        globalInferenceGateway:
          url: http://<internal_gw_svc>.redhat-ods-applications.svc.cluster.local/<llmisvc_namespace>/<llmisvc_name>
          requestTimeout: 5m
          maxRetries: 3
          initialBackoff: 1s
          maxBackoff: 60s
          inferenceObjective: batch-sheddable
      gc:
        interval: 30m
      tls:
        enabled: true
        certManager:
          issuerName: opendatahub-selfsigned-issuer
          issuerKind: ClusterIssuer
          dnsNames:
          - batch-gateway-apiserver
          - batch-gateway-apiserver.<batch_gateway_namespace>.svc.cluster.local
          - localhost
    ```

    where:

    `<batch_gateway_namespace>`
    :   Specifies the namespace where the batch gateway is deployed.

    `<s3_region>`
    :   Specifies the S3 region, for example `us-east-1`.

    `<s3_endpoint>`
    :   Specifies the S3 endpoint URL. For MinIO deployed in-cluster, use `http://minio.<batch_gateway_namespace>.svc.cluster.local:9000`.

    `<s3_access_key_id>`
    :   Specifies the S3 access key ID.

    `<s3_bucket_name>`
    :   Specifies the S3 bucket name for batch input and output files.

    `<internal_gw_svc>`
    :   Specifies the service name returned by the `kubectl get svc` command in the previous step.

    `<llmisvc_namespace>`
    :   Specifies the namespace of the `LLMInferenceService`.

    `<llmisvc_name>`
    :   Specifies the name of the `LLMInferenceService` resource.

    Apply the `LLMBatchGateway` resource:

    ```terminal
    $ kubectl apply -f llm-batch-gateway.yaml
    ```

    Wait for the batch gateway to become ready:

    ```terminal
    $ kubectl wait llmbatchgateway/batch-gateway -n <batch_gateway_namespace> \
        --for=condition=Ready --timeout=300s
    ```

    The Batch Gateway Operator deploys the batch-gateway-apiserver, batch-processor, and garbage-collector components. Component images are pinned by the operator from its deployment configuration.

    !!! note
        The `passThroughHeaders` field ensures the processor forwards the end user’s bearer token on inference calls. Without this field, the internal gateway cannot attribute inference traffic to the original caller and model-level authorization checks will fail.

    !!! note
        To use filesystem storage instead of S3, replace the `fileStorage.s3` section with:

        ```yaml
        fileStorage:
          fs:
            basePath: /tmp/batch-gateway
            claimName: <your-pvc-name>
        ```

        The PersistentVolumeClaim must have `ReadWriteMany` access mode, which requires a storage class such as NFS, CephFS, or similar.

12. Create an `HTTPRoute` CR and a `DestinationRule` to route external batch API traffic to the batch-gateway-apiserver.

    Save the following YAML to a file named `batch-api-route.yaml`:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: HTTPRoute
    metadata:
      name: batch-route
      namespace: <batch_gateway_namespace>
    spec:
      parentRefs:
      - name: inference-gateway
        namespace: redhat-ods-applications
      rules:
      - matches:
        - path:
            type: PathPrefix
            value: /v1/batches
        - path:
            type: PathPrefix
            value: /v1/files
        backendRefs:
        - name: batch-gateway-apiserver
          port: 8000
    ```

    Apply the HTTPRoute resource:

    ```terminal
    $ kubectl apply -f batch-api-route.yaml
    ```

    Create a `DestinationRule` for TLS re-encryption between the inference gateway and the batch apiserver. Save the following YAML to a file named `batch-gateway-backend-tls.yaml`:

    ```yaml
    apiVersion: networking.istio.io/v1
    kind: DestinationRule
    metadata:
      name: batch-gateway-backend-tls
      namespace: redhat-ods-applications
    spec:
      host: batch-gateway-apiserver.<batch_gateway_namespace>.svc.cluster.local
      trafficPolicy:
        portLevelSettings:
        - port:
            number: 8000
          tls:
            mode: SIMPLE
            insecureSkipVerify: true
    ```

    Apply the DestinationRule:

    ```terminal
    $ kubectl apply -f batch-gateway-backend-tls.yaml
    ```

    !!! note
        The `DestinationRule` enables TLS origination from the inference gateway to the batch apiserver. The `insecureSkipVerify: true` setting is appropriate when using a self-signed certificate from cert-manager. For production environments, configure a trusted CA and set `insecureSkipVerify: false`.

13. Optional: Apply an `AuthPolicy` CR for the batch API routes.

    This step requires Kuadrant. If you did not install Kuadrant, skip this step and the following `RateLimitPolicy` step, and enforce authentication and rate limiting on the batch API through another mechanism.

    Save the following YAML to a file named `batch-api-authpolicy.yaml`:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: AuthPolicy
    metadata:
      name: batch-route-auth
      namespace: <batch_gateway_namespace>
    spec:
      targetRef:
        group: gateway.networking.k8s.io
        kind: HTTPRoute
        name: batch-route
      rules:
        authentication:
          kubernetes-user:
            kubernetesTokenReview:
              audiences:
              - https://kubernetes.default.svc
        response:
          success:
            filters:
              identity:
                json:
                  properties:
                    username:
                      selector: auth.identity.user.username
    ```

    Apply the `AuthPolicy` CR:

    ```terminal
    $ kubectl apply -f batch-api-authpolicy.yaml
    ```

    The batch API `AuthPolicy` performs authentication only. Model-level authorization is enforced by the `batch-llm-route-auth``AuthPolicy` on the internal gateway when the processor forwards inference requests. The `response.success.filters.identity` block exposes the authenticated username in a flattened path that `RateLimitPolicy` counters can reference.

14. Optional: Apply a `RateLimitPolicy` CR to enforce per-user rate limits on the batch API.

    This step requires Kuadrant and the `batch-api-authpolicy``AuthPolicy` from the previous step, which exposes the identity filter that the rate limit counter references.

    Save the following YAML to a file named `batch-rate-limit-policy.yaml`:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: RateLimitPolicy
    metadata:
      name: batch-ratelimit
      namespace: <batch_gateway_namespace>
    spec:
      targetRef:
        group: gateway.networking.k8s.io
        kind: HTTPRoute
        name: batch-route
      limits:
        per-user:
          rates:
          - limit: 20
            window: 1m
          counters:
          - expression: auth.identity.username
    ```

    Apply the `RateLimitPolicy` resource:

    ```terminal
    $ kubectl apply -f batch-rate-limit-policy.yaml
    ```

    !!! note
        The counter uses the flattened path `auth.identity.username`, which matches the identity filter exposed by the batch API `AuthPolicy`. Using `auth.identity.user.username` instead will cause rate limiting to silently fail.

15. Create `InferenceObjective` resources for flow control.

    `InferenceObjective` resources assign requests to priority bands based on the `x-gateway-inference-objective` header. The batch processor sends the `batch-sheddable` objective on each inference request.

    !!! important
        Flow control between interactive and batch traffic is enforced by the EPP based on `InferenceObjective` priorities, independently of Kuadrant.

    Discover the `InferencePool` name created by the `LLMInferenceService`:

    ```terminal
    $ POOL_NAME=$(kubectl get inferencepool -n <llmisvc_namespace> -o json | \
        jq -r --arg owner "<llmisvc_name>" \
        '.items[] | select(.metadata.ownerReferences[]?.name == $owner) | .metadata.name' | head -1)
    ```

    Save the following YAML to a file named `batch-inference-objectives.yaml`:

    ```yaml
    apiVersion: inference.networking.x-k8s.io/v1alpha2
    kind: InferenceObjective
    metadata:
      name: interactive-default
      namespace: <llmisvc_namespace>
    spec:
      priority: 100
      poolRef:
        group: inference.networking.k8s.io
        name: <inference_pool_name>
    ---
    apiVersion: inference.networking.x-k8s.io/v1alpha2
    kind: InferenceObjective
    metadata:
      name: batch-sheddable
      namespace: <llmisvc_namespace>
    spec:
      priority: -1
      poolRef:
        group: inference.networking.k8s.io
        name: <inference_pool_name>
    ```

    where:

    `<llmisvc_namespace>`
    :   Specifies the namespace where the `InferencePool` is deployed.

    `<inference_pool_name>`
    :   Specifies the name of the `InferencePool` resource for the target model. Use the value returned by the `jq` command in the previous step.

    Apply the `InferenceObjective` resources:

    ```terminal
    $ kubectl apply -f batch-inference-objectives.yaml
    ```

    The `interactive-default` objective at priority 100 ensures interactive requests are always dispatched before batch requests. The `batch-sheddable` objective at priority -1 means batch requests are the first to be shed when the system reaches saturation, protecting real-time inference SLOs. Interactive clients can optionally send `x-gateway-inference-objective: interactive-default` to get the highest priority. Requests without an objective header default to priority 0, which still outranks batch.


## Verification

1.  Verify that the batch gateway pods are running:

    ```terminal
    $ kubectl get pods -n <batch_gateway_namespace>
    ```

    The output shows pods for the batch-gateway-apiserver, batch-gateway-processor, and batch-gateway-gc components in `Running` status.

2.  Verify the gateways are programmed:

    ```terminal
    $ kubectl get gateway -n redhat-ods-applications
    ```

    The output shows `inference-gateway` and `batch-internal-gateway` with `Programmed=True`.

3.  Verify the `InferenceObjective` resources are created:

    ```terminal
    $ kubectl get inferenceobjective -n <llmisvc_namespace>
    ```

    The output shows `interactive-default` at priority 100 and `batch-sheddable` at priority -1.

4.  Submit a test batch job to verify the subsystem is functioning:
    1.  Create a test JSONL input file:

        ```terminal
        $ cat > /tmp/test-batch.jsonl << 'EOF'
        {"custom_id": "test-1", "method": "POST", "url": "/v1/chat/completions", "body": {"model": "<model_name>", "messages": [{"role": "user", "content": "Hello"}], "max_tokens": 10}}
        EOF
        ```

    2.  Upload the file:

        ```terminal
        $ curl -sk -X POST "https://<batch_gateway_url>/v1/files" \
          -H "Authorization: Bearer <auth_token>" \
          -F "file=@/tmp/test-batch.jsonl" \
          -F "purpose=batch"
        ```

    3.  Create a batch job by using the returned `file_id`:

        ```terminal
        $ curl -sk -X POST "https://<batch_gateway_url>/v1/batches" \
          -H "Authorization: Bearer <auth_token>" \
          -H "Content-Type: application/json" \
          -d '{
            "input_file_id": "<file_id>",
            "endpoint": "/v1/chat/completions",
            "completion_window": "24h"
          }'
        ```

    4.  Poll the batch status until it reaches `completed`:

        ```terminal
        $ curl -sk "https://<batch_gateway_url>/v1/batches/<batch_id>" \
          -H "Authorization: Bearer <auth_token>"
        ```

        A successful test batch job transitions through `validating`, `in_progress`, `finalizing`, and `completed` states. The response includes an `output_file_id` field when the batch reaches `completed`.

    5.  Download the inference output file by using the `output_file_id` from the completed batch:

        ```terminal
        $ curl -sk "https://<batch_gateway_url>/v1/files/<output_file_id>/content" \
          -H "Authorization: Bearer <auth_token>" \
          -o /tmp/test-batch-output.jsonl
        ```


<related-links>
&#10;    <link format="html" href="https://github.com/opendatahub-io/batch-gateway/tree/main/docs/guides/deploy-xks.md" scope="external">&#10;      <linktext>Batch gateway xKS deployment guide</linktext>&#10;    </link>&#10;  
</related-links>
