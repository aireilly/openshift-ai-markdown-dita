---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure batch inference for Distributed Inference with llm-d on OpenShift {#llmd-configuring-batch-inference-on-ocp}

You can deploy and configure the batch inference subsystem for Distributed Inference with llm-d to enable asynchronous batch job submission on shared GPU infrastructure on OpenShift clusters without Red Hat OpenShift AI. The batch gateway is installed by using the batch-gateway Helm chart and routes inference requests through an internal ClusterIP gateway to enforce model-level authorization while bypassing per-user token rate limits on the external gateway.

## Prerequisites

-   You have an OpenShift 4.x cluster with GPU nodes.
-   You have installed the OpenShift CLI \(`oc`\), `helm`, `git`, `curl`, `jq`, and `yq`.
-   You have installed cert-manager.

    For more information, see [Installing cert-manager](https://cert-manager.io/docs/installation/helm/).

-   You have installed Istio with the `ENABLE_GATEWAY_API_INFERENCE_EXTENSION` pilot environment variable set to `true`.

    For more information, see [Installing Istio with Helm](https://istio.io/latest/docs/setup/install/helm/).

-   You have installed the Gateway API and Gateway API Inference Extension \(GAIE\) CRDs.
-   Optional: You have installed Kuadrant and created a `Kuadrant` custom resource \(CR\) if you want gateway-level authentication, authorization, and rate limiting.

    Kuadrant is not required for the batch inference subsystem to function. The `AuthPolicy` and `RateLimitPolicy` steps in this procedure depend on Kuadrant; skip those steps if you do not install it, and enforce equivalent access controls through another mechanism. Flow control between interactive and batch traffic is handled separately by the Endpoint Picker \(EPP\) and does not depend on Kuadrant. For more information, see [Installing Kuadrant on OpenShift](https://docs.kuadrant.io/latest/kuadrant-operator/doc/install/install-openshift/).

-   You have deployed a model with the llm-d stack using an `InferencePool`, Endpoint Picker \(EPP\), and vLLM model server.

    The EPP must be configured with `InferenceObjective` priorities to enforce flow control between interactive and batch traffic. For more information, see [llm-d quickstart](https://llm-d.ai/docs/getting-started/quickstart).

-   You have created an external Istio `Gateway` CR with HTTP and HTTPS listeners.
-   You have a Redis or Valkey instance available for job queuing.

    In disconnected environments, deploy Redis or Valkey on the local cluster.

-   You have a PostgreSQL instance available for batch metadata storage.

    In disconnected environments, deploy PostgreSQL on the local cluster.

-   You have S3-compatible storage, such as AWS S3, MinIO, or Ceph, available for batch input and output files.

    In disconnected environments, deploy MinIO or another S3-compatible storage service on the local cluster.


## Procedure

1.  Label the namespace where your model is deployed to allow the external gateway to accept routes from it:

    ```terminal
    $ oc label namespace <llm_namespace> llm-d.ai/gateway-route=true --overwrite
    ```

    where:

    `<llm_namespace>`
    :   Specifies the namespace where the llm-d model, `InferencePool`, and EPP are deployed.

2.  Grant users access to the model by creating a `Role` and `RoleBinding` for the `inferencepools` resource:

    ```terminal
    $ oc apply -f - <<EOF
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: model-access
      namespace: <llm_namespace>
    rules:
    - apiGroups: ["inference.networking.k8s.io"]
      resources: ["inferencepools"]
      resourceNames: ["<model_name>"]
      verbs: ["get"]
    ---
    apiVersion: rbac.authorization.k8s.io/v1
    kind: RoleBinding
    metadata:
      name: model-access-binding
      namespace: <llm_namespace>
    subjects:
    - kind: ServiceAccount
      name: <service_account_name>
      namespace: <llm_namespace>
    roleRef:
      kind: Role
      name: model-access
      apiGroup: rbac.authorization.k8s.io
    EOF
    ```

    where:

    `<llm_namespace>`
    :   Specifies the namespace where the model is deployed.

    `<model_name>`
    :   Specifies the model name used in the URL path. The `resourceNames` value must match the model name in the URL, not the `InferencePool` object name.

    `<service_account_name>`
    :   Specifies the name of the `ServiceAccount` that requires access to the model.

    Verify that the user has access:

    ```terminal
    $ oc auth can-i get inferencepools/<model_name> -n <llm_namespace> --as=system:serviceaccount:<llm_namespace>:<service_account_name>
    ```

    Expected output: `yes`.

3.  Create `InferenceObjective` CRs for flow control priority bands.

    !!! important
        Flow control between interactive and batch traffic is enforced by the EPP based on `InferenceObjective` priorities, independently of Kuadrant.

    Save the following YAML to a file named `inference-objectives.yaml`:

    ```yaml
    apiVersion: llm-d.ai/v1alpha2
    kind: InferenceObjective
    metadata:
      name: interactive-default
      namespace: <llm_namespace>
    spec:
      priority: 100
      poolRef:
        name: <inference_pool_name>
    ---
    apiVersion: llm-d.ai/v1alpha2
    kind: InferenceObjective
    metadata:
      name: batch-sheddable
      namespace: <llm_namespace>
    spec:
      priority: -1
      poolRef:
        name: <inference_pool_name>
    ```

    where:

    `<llm_namespace>`
    :   Specifies the namespace where the `InferencePool` is deployed.

    `<inference_pool_name>`
    :   Specifies the name of the `InferencePool` resource for the model.

    Apply the InferenceObjective CRs:

    ```terminal
    $ oc apply -f inference-objectives.yaml
    ```

    The `interactive-default` objective at priority 100 ensures interactive requests are always dispatched before batch requests. The `batch-sheddable` objective at priority -1 means batch requests are shed immediately when the backend is saturated, and the batch processor retries with exponential backoff.

4.  Create an internal ClusterIP gateway for batch processor inference routing.

    The batch processor routes inference requests through this internal gateway to enforce model-level authorization while bypassing per-user token rate limits on the external gateway.

    Save the following YAML to a file named `batch-internal-gateway.yaml`:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: Gateway
    metadata:
      name: batch-internal-gateway
      namespace: <gateway_namespace>
      annotations:
        networking.istio.io/service-type: ClusterIP
    spec:
      gatewayClassName: istio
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

    where:

    `<gateway_namespace>`
    :   Specifies the namespace of the external gateway, for example `istio-ingress`.

    Apply the Gateway CR:

    ```terminal
    $ oc apply -f batch-internal-gateway.yaml
    ```

    Wait for the gateway to be programmed:

    ```terminal
    $ oc wait --for=condition=Programmed --timeout=300s -n <gateway_namespace> gateway/batch-internal-gateway
    ```

    !!! important
        The `networking.istio.io/service-type: ClusterIP` annotation ensures the gateway is not externally accessible. The internal gateway uses HTTP only because traffic is cluster-internal.

5.  Create an `HTTPRoute` CR to route batch processor inference requests to the model server through the internal gateway.

    Save the following YAML to a file named `batch-llm-route.yaml`:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: HTTPRoute
    metadata:
      name: batch-llm-route
      namespace: <llm_namespace>
    spec:
      parentRefs:
      - name: batch-internal-gateway
        namespace: <gateway_namespace>
      rules:
      - matches:
        - path:
            type: PathPrefix
            value: /<llm_namespace>/<model_name>/v1/completions
        filters:
        - type: URLRewrite
          urlRewrite:
            path:
              type: ReplacePrefixMatch
              replacePrefixMatch: /v1/completions
        backendRefs:
        - group: inference.networking.k8s.io
          kind: InferencePool
          name: <inference_pool_name>
      - matches:
        - path:
            type: PathPrefix
            value: /<llm_namespace>/<model_name>/v1/chat/completions
        filters:
        - type: URLRewrite
          urlRewrite:
            path:
              type: ReplacePrefixMatch
              replacePrefixMatch: /v1/chat/completions
        backendRefs:
        - group: inference.networking.k8s.io
          kind: InferencePool
          name: <inference_pool_name>
    ```

    where:

    `<llm_namespace>`
    :   Specifies the namespace where the model is deployed.

    `<model_name>`
    :   Specifies the user-facing model name used in the URL path.

    `<gateway_namespace>`
    :   Specifies the namespace of the internal gateway.

    `<inference_pool_name>`
    :   Specifies the name of the `InferencePool` resource for the model.

    Apply the HTTPRoute CR:

    ```terminal
    $ oc apply -f batch-llm-route.yaml
    ```

6.  Optional: Create an `AuthPolicy` CR for the batch-llm-route to enforce model-level authorization on the internal gateway:

    This step requires Kuadrant. If you did not install Kuadrant, skip this step and enforce model-level authorization on the internal gateway through another mechanism.

    Save the following YAML to a file named `batch-llm-route-auth.yaml`:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: AuthPolicy
    metadata:
      name: batch-llm-route-auth
      namespace: <llm_namespace>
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
                  value: inference.networking.k8s.io
                resource:
                  value: inferencepools
                namespace:
                  expression: request.path.split("/")[1]
                name:
                  expression: request.path.split("/")[2]
                verb:
                  value: get
    ```

    Apply the AuthPolicy CR:

    ```terminal
    $ oc apply -f batch-llm-route-auth.yaml
    ```

    The batch-llm-route has an `AuthPolicy` for authentication and authorization but no `TokenRateLimitPolicy`. Batch inference requests are exempt from per-user token rate limits.

7.  Create a namespace for the batch gateway and label it for gateway route attachment:

    ```terminal
    $ oc create namespace <batch_namespace>
    $ oc label namespace <batch_namespace> llm-d.ai/gateway-route=true --overwrite
    ```

    where:

    `<batch_namespace>`
    :   Specifies the namespace for the batch gateway deployment, for example `batch-api`.

8.  Deploy infrastructure dependencies for the batch gateway.

    The batch gateway requires Redis or Valkey for job queuing, PostgreSQL for metadata storage, and S3-compatible storage for batch files. Deploy these services before installing the batch gateway Helm chart.

    For production deployments, use managed services or deploy these components with appropriate persistence, backups, and high availability. For development or testing environments, you can deploy minimal instances by using Helm charts or OpenShift manifests.

    !!! note
        For example deployment manifests for Redis, PostgreSQL, and MinIO, see the [batch gateway Kubernetes deployment guide](https://github.com/opendatahub-io/batch-gateway/tree/main/docs/guides/deploy-k8s.md).

9.  Create a `Secret` with connection details for Redis, PostgreSQL, and S3-compatible storage.

    ```terminal
    $ oc create secret generic batch-gateway-secrets \
        --namespace <batch_namespace> \
        --from-literal=redis-url="redis://<redis_host>:<redis_port>/0" \
        --from-literal=postgresql-url="postgresql://<db_user>:<db_password>@<db_host>:<db_port>/<db_name>?sslmode=disable" \
        --from-literal=s3-secret-access-key="<s3_secret_key>" \
        --dry-run=client -o yaml | oc apply -f -
    ```

    where:

    `<batch_namespace>`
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
        S3 configuration settings such as region, endpoint, access key ID, and bucket name are non-sensitive and are configured through Helm chart values, not in this secret. Only the S3 secret access key belongs in the secret.

10. Install the batch gateway by using the Helm chart.

    Discover the internal gateway’s service name and construct the model gateway URL:

    ```terminal
    $ INTERNAL_GW_SVC=$(kubectl get svc -n <gateway_namespace> \
        -l "gateway.networking.k8s.io/gateway-name=batch-internal-gateway" \
        -o jsonpath='{.items[0].metadata.name}')
    ```

    Install the batch-gateway Helm chart:

    ```terminal
    $ helm upgrade --install batch-gateway ./charts/batch-gateway \
        --namespace <batch_namespace> \
        --set "global.secretName=batch-gateway-secrets" \
        --set "global.dbClient.type=postgresql" \
        --set "global.fileClient.type=s3" \
        --set "global.fileClient.s3.endpoint=http://<minio_host>:<minio_port>" \
        --set "global.fileClient.s3.region=<s3_region>" \
        --set "global.fileClient.s3.bucket=<s3_bucket_name>" \
        --set "global.fileClient.s3.accessKeyId=<s3_access_key_id>" \
        --set "global.fileClient.s3.prefix=<s3_bucket_name>" \
        --set "global.fileClient.s3.usePathStyle=true" \
        --set "global.fileClient.s3.autoCreateBucket=true" \
        --set "processor.config.modelGateways.<model_name>.url=http://${INTERNAL_GW_SVC}.<gateway_namespace>.svc.cluster.local/<llm_namespace>/<model_name>" \
        --set "processor.config.modelGateways.<model_name>.requestTimeout=5m" \
        --set "processor.config.modelGateways.<model_name>.maxRetries=3" \
        --set "processor.config.modelGateways.<model_name>.initialBackoff=1s" \
        --set "processor.config.modelGateways.<model_name>.maxBackoff=60s" \
        --set "processor.config.modelGateways.<model_name>.inferenceObjective=batch-sheddable" \
        --set "apiserver.config.batchAPI.passThroughHeaders={Authorization}" \
        --set apiserver.tls.enabled=true \
        --set apiserver.tls.certManager.enabled=true \
        --set apiserver.tls.certManager.issuerName=selfsigned-issuer \
        --set apiserver.tls.certManager.issuerKind=ClusterIssuer \
        --set "apiserver.tls.certManager.dnsNames={batch-gateway-apiserver,batch-gateway-apiserver.<batch_namespace>.svc.cluster.local,localhost}"
    ```

    where:

    `<batch_namespace>`
    :   Specifies the namespace for the batch gateway deployment.

    `<minio_host>`
    :   Specifies the hostname of the S3-compatible storage endpoint. For MinIO deployed in-cluster, use `minio.<batch_namespace>.svc.cluster.local`.

    `<minio_port>`
    :   Specifies the port number of the S3-compatible storage endpoint, default 9000 for MinIO.

    `<s3_region>`
    :   Specifies the S3 region, for example `us-east-1`.

    `<s3_bucket_name>`
    :   Specifies the S3 bucket name for batch input and output files.

    `<s3_access_key_id>`
    :   Specifies the S3 access key ID.

    `<model_name>`
    :   Specifies the user-facing model name. This value must match the model name in the URL path used by the LLM HTTPRoute.

    `<gateway_namespace>`
    :   Specifies the namespace of the internal gateway.

    `<llm_namespace>`
    :   Specifies the namespace where the model is deployed.

    The `inferenceObjective` value sets the `x-gateway-inference-objective` header on every inference request. The EPP flow control uses this header to assign the request to the batch priority band at priority -1. Without this setting, batch requests default to priority 0 and compete equally with interactive traffic.

    The `passThroughHeaders` setting ensures the processor forwards the end user’s bearer token on inference calls. Without it, the internal gateway cannot attribute inference traffic to the original caller and model-level authorization checks will fail.

    !!! note
        To use filesystem storage instead of S3, replace the S3 options with:

        ```terminal
            --set "global.fileClient.type=fs" \
            --set "global.fileClient.fs.basePath=/tmp/batch-gateway" \
            --set "global.fileClient.fs.pvcName=<your_pvc_name>"
        ```

        The PersistentVolumeClaim must have `ReadWriteMany` access mode.

11. Create an `HTTPRoute` CR and a `DestinationRule` CR to route external batch API traffic to the batch-gateway-apiserver.

    Save the following YAML to a file named `batch-route.yaml`:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: HTTPRoute
    metadata:
      name: batch-route
      namespace: <batch_namespace>
    spec:
      parentRefs:
      - name: <gateway_name>
        namespace: <gateway_namespace>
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

    Apply the HTTPRoute CR:

    ```terminal
    $ oc apply -f batch-route.yaml
    ```

    Create a `DestinationRule` CR for TLS re-encryption between the gateway and the batch apiserver. Save the following YAML to a file named `batch-destination-rule.yaml`:

    ```yaml
    apiVersion: networking.istio.io/v1
    kind: DestinationRule
    metadata:
      name: batch-gateway-backend-tls
      namespace: <gateway_namespace>
    spec:
      host: batch-gateway-apiserver.<batch_namespace>.svc.cluster.local
      trafficPolicy:
        portLevelSettings:
        - port:
            number: 8000
          tls:
            mode: SIMPLE
            insecureSkipVerify: true
    ```

    Apply the DestinationRule CR:

    ```terminal
    $ oc apply -f batch-destination-rule.yaml
    ```

    !!! note
        The `DestinationRule` uses `insecureSkipVerify: true` because the batch apiserver uses a self-signed certificate from cert-manager. For production deployments, configure a trusted CA and set `insecureSkipVerify: false`.

12. Optional: Create an `AuthPolicy` CR for the batch API route to enforce authentication:

    This step requires Kuadrant. If you did not install Kuadrant, skip this step and the following `RateLimitPolicy` step, and enforce authentication and rate limiting on the batch API through another mechanism.

    Save the following YAML to a file named `batch-route-auth.yaml`:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: AuthPolicy
    metadata:
      name: batch-route-auth
      namespace: <batch_namespace>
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
    ```

    Apply the AuthPolicy CR:

    ```terminal
    $ oc apply -f batch-route-auth.yaml
    ```

    The batch API `AuthPolicy` performs authentication only. Model-level authorization is enforced by the `batch-llm-route-auth` policy on the internal gateway when the processor forwards inference requests.

13. Optional: Create a `RateLimitPolicy` CR to enforce per-user rate limits on the batch API:

    This step requires Kuadrant.

    Save the following YAML to a file named `batch-ratelimit.yaml`:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: RateLimitPolicy
    metadata:
      name: batch-ratelimit
      namespace: <batch_namespace>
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
          - expression: auth.identity.user.username
    ```

    Apply the RateLimitPolicy CR:

    ```terminal
    $ oc apply -f batch-ratelimit.yaml
    ```


## Verification

1.  Verify that the model pods are running:

    ```terminal
    $ oc get pods -n <llm_namespace>
    ```

2.  Verify that the batch gateway pods are running:

    ```terminal
    $ oc get pods -n <batch_namespace>
    ```

    The output shows pods for the batch-gateway-apiserver, batch-gateway-processor, and batch-gateway-gc components in `Running` status, along with infrastructure pods for Redis, PostgreSQL, and MinIO.

3.  Verify that the gateways are programmed:

    ```terminal
    $ oc get gateway -n <gateway_namespace>
    ```

    Both the external gateway and `batch-internal-gateway` should show `Programmed=True`.

4.  Verify that all HTTPRoutes are created:

    ```terminal
    $ oc get httproute -A
    ```

    The output shows `batch-llm-route` in the model namespace and `batch-route` in the batch namespace.

5.  Verify that the InferenceObjective resources are created:

    ```terminal
    $ oc get inferenceobjective -n <llm_namespace>
    ```

    The output shows `interactive-default` at priority 100 and `batch-sheddable` at priority -1.

6.  Submit a test batch job to verify the subsystem is functioning:
    1.  Create a test JSONL input file:

        ```terminal
        $ cat > /tmp/test-batch.jsonl << 'EOF'
        {"custom_id": "test-1", "method": "POST", "url": "/v1/chat/completions", "body": {"model": "<model_name>", "messages": [{"role": "user", "content": "Hello"}], "max_tokens": 10}}
        EOF
        ```

    2.  Upload the file:

        ```terminal
        $ curl -sk -X POST "https://<gateway_url>/v1/files" \
          -H "Authorization: Bearer <auth_token>" \
          -F "file=@/tmp/test-batch.jsonl" \
          -F "purpose=batch"
        ```

    3.  Create a batch job by using the returned `file_id`:

        ```terminal
        $ curl -sk -X POST "https://<gateway_url>/v1/batches" \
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
        $ curl -sk "https://<gateway_url>/v1/batches/<batch_id>" \
          -H "Authorization: Bearer <auth_token>"
        ```

        A successful test batch job transitions through `validating`, `in_progress`, `finalizing`, and `completed` states. The response includes an `output_file_id` field when the batch reaches `completed`.

        !!! note
            The gateway uses a self-signed certificate. Use the `-k` flag with `curl` to skip certificate verification, or configure a trusted CA for production deployments.

    5.  Download the inference output file by using the `output_file_id` from the completed batch:

        ```terminal
        $ curl -sk "https://<gateway_url>/v1/files/<output_file_id>/content" \
          -H "Authorization: Bearer <auth_token>" \
          -o /tmp/test-batch-output.jsonl
        ```


<related-links>
&#10;    <link format="html" href="https://github.com/opendatahub-io/batch-gateway/tree/main/docs/guides/deploy-k8s.md" scope="external">&#10;      <linktext>Batch gateway deployment guide</linktext>&#10;    </link>&#10;    <link format="html" href="https://llm-d.ai/docs/getting-started/quickstart" scope="external">&#10;      <linktext>llm-d quickstart</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.kuadrant.io/latest/kuadrant-operator/doc/install/install-openshift/" scope="external">&#10;      <linktext>Installing Kuadrant on OpenShift</linktext>&#10;    </link>&#10;  
</related-links>
