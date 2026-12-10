---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure batch inference for Distributed Inference with llm-d with OpenShift AI {#llmd-configuring-batch-inference}

You can deploy and configure the batch inference subsystem for Distributed Inference with llm-d on OpenShift when your platform team already manages the RHOAI operator and the `DataScienceCluster` directly, through the AI Gateway component in the `DataScienceCluster` resource.

## Prerequisites

-   Distributed Inference with llm-d is deployed and you have configured the inference gateway.
-   You have cluster administrator access, and access to create an `OperatorGroup` and `Subscription` in Operator Lifecycle Manager \(OLM\) unless your platform team manages this for you.
-   You have installed the OpenShift CLI \(`oc`\). For more information, see [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli).
-   A PostgreSQL instance for job records and, with the PostgreSQL transport, the async dispatch queue. A Redis or Valkey instance is needed only if you plan to use the `asyncConfig.redis` transport. See the transport variants concept to choose a transport before you continue.
-   S3-compatible storage, such as AWS S3, MinIO, or Ceph, or an RWX-capable `PersistentVolumeClaim` for filesystem storage.
-   A Prometheus instance that scrapes the llm-d router and the model servers, and that requires no bearer token, if you use the `prometheus-budget` dispatch gate shown in this procedure.

## About this task

Your platform team manages the RHOAI operator subscription and the `DataScienceCluster`, so you create or verify them directly. Enabling the AI Gateway component's `batchGateway` deploys the BatchGateway operator; you then create the routing, flow control, backing service, and `LLMBatchGateway` resources yourself. `processor.asyncConfig` is required on every `LLMBatchGateway` resource in Red Hat OpenShift AI 3.6. The 3.6 operator rejects `dispatchMode: sync` and no longer has the `globalInferenceGateway` field.

## Procedure

1.  Install the RHOAI operator through OLM:

    ```bash
    oc create namespace redhat-ods-operator 2>/dev/null || true
    
    oc apply -f - <<'EOF'
    apiVersion: operators.coreos.com/v1
    kind: OperatorGroup
    metadata:
      name: rhods-operator
      namespace: redhat-ods-operator
    spec: {}
    ---
    apiVersion: operators.coreos.com/v1alpha1
    kind: Subscription
    metadata:
      name: rhods-operator
      namespace: redhat-ods-operator
    spec:
      channel: stable-3.x
      installPlanApproval: Automatic
      name: rhods-operator
      source: redhat-operators
      sourceNamespace: openshift-marketplace
    EOF
    ```

    Use the supported channel for the release: `stable-3.x` for the 3.x series, or a versioned channel such as `stable-3.6` matching your installed RHOAI version.

2.  Wait for the operator to become ready, then create or verify the `DataScienceCluster` with the batch gateway component enabled:

    ```bash
    until oc get csv -n redhat-ods-operator 2>/dev/null | grep -q Succeeded; do sleep 10; done
    until oc get crd datascienceclusters.datasciencecluster.opendatahub.io &>/dev/null; do sleep 5; done
    
    oc get datasciencecluster default-dsc -o yaml
    ```

    Confirm that the installed operator serves the `v3` API version before applying:

    ```bash
    oc get crd datascienceclusters.datasciencecluster.opendatahub.io \
      -o jsonpath='{.spec.versions[?(@.served==true)].name}'
    ```

    Create or update the `DataScienceCluster`:

    ```bash
    oc apply -f - <<'EOF'
    apiVersion: datasciencecluster.opendatahub.io/v3
    kind: DataScienceCluster
    metadata:
      name: default-dsc
    spec:
      components:
        kserve:
          managementState: Managed
        aigateway:
          managementState: Managed
          modelsAsAService:
            managementState: Removed
          batchGateway:
            managementState: Managed
    EOF
    ```

    Wait for the `DataScienceCluster` to reconcile; the operator creates the batch gateway namespace and deploys the BatchGateway Operator.

3.  Wait for the `DataScienceCluster` to report `Ready`:

    ```bash
    oc wait datasciencecluster/default-dsc --for=jsonpath='{.status.phase}'=Ready --timeout=600s
    ```

    Operator enablement is complete at this point. Continue with the remaining steps to configure routing, flow control, backing services, and the `LLMBatchGateway` resource.

4.  Create an internal ClusterIP gateway for batch processor inference routing. The batch processor routes inference requests through this internal gateway to enforce model-level authorization while bypassing per-user token rate limits on the external gateway.

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: Gateway
    metadata:
      name: batch-internal-gateway
      namespace: openshift-ingress
      annotations:
        networking.istio.io/service-type: ClusterIP
    spec:
      gatewayClassName: openshift-default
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

    ```bash
    oc apply -f batch-internal-gateway.yaml
    ```

    The `networking.istio.io/service-type: ClusterIP` annotation ensures the gateway is not externally accessible. The internal gateway uses HTTP only because traffic is cluster-internal.

5.  Create an `HTTPRoute` to route batch processor inference requests to the model server through the internal gateway. The batch processor rewrites the request path to match the model server's API and includes the user's original authentication token.

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: HTTPRoute
    metadata:
      name: batch-llm-route
      namespace: <llmisvc_namespace>
    spec:
      parentRefs:
        - name: batch-internal-gateway
          namespace: openshift-ingress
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
            - group: inference.networking.k8s.io
              kind: InferencePool
              name: <inference_pool_name>
    ```

    Add a matching rule for each supported endpoint your model serves, such as `/v1/completions`, `/v1/embeddings`, `/v1/responses`, and `/v1/moderations`. Apply the resource:

    ```bash
    oc apply -f batch-llm-route.yaml
    ```

6.  Create an `AuthPolicy` for the `batch-llm-route` to enforce model-level authorization:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: AuthPolicy
    metadata:
      name: batch-llm-authpolicy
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
                  value: inference.networking.k8s.io
                resource:
                  value: inferencepools
                namespace:
                  value: <llmisvc_namespace>
                name:
                  value: <inference_pool_name>
                verb:
                  value: get
        response:
          success:
            headers:
              "X-MaaS-Username":
                plain:
                  selector: auth.identity.user.username
    ```

    ```bash
    oc apply -f batch-llm-authpolicy.yaml
    ```

    The `AuthPolicy` validates the user's Kubernetes token and checks, by using `SubjectAccessReview`, whether the user, directly or through a group, has permission to `get` the `InferencePool` that the route sends requests to.

7.  Create a Kubernetes Secret with connection details for PostgreSQL, Redis \(if selected\), and S3-compatible storage:

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: batch-gateway-secrets
      namespace: <batch_gateway_namespace>
    type: Opaque
    stringData:
      postgresql-url: "postgresql://<db_user>:<db_password>@<db_host>:<db_port>/<db_name>?sslmode=verify-full"
      redis-url: "redis://<redis_host>:<redis_port>/0"
      s3-secret-access-key: "<s3_secret_key>"
    ```

    For the PostgreSQL transport, the core processor and async processor reuse `postgresql-url`; omit `redis-url` unless you selected the Redis transport. S3 configuration settings such as region, endpoint, access key ID, and bucket name are non-sensitive and are configured in the `LLMBatchGateway` resource, not in this Secret. Apply the Secret:

    ```bash
    oc apply -f batch-gateway-secrets.yaml
    ```

8.  Deploy infrastructure dependencies for the batch gateway: the PostgreSQL, Redis or Valkey \(if selected\), and S3-compatible storage instances referenced in the preceding steps. For production deployments, use managed services or deploy these components with appropriate persistence, backups, and high availability.

9.  Create an `InferenceObjective` at priority -1 for batch workloads. The `LLMBatchGateway` resource that you create later references it, so create it first.

    ```yaml
    apiVersion: llm-d.ai/v1alpha2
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

    ```bash
    oc apply -f batch-inference-objective.yaml
    ```

    The negative priority value means batch requests run at lower priority than interactive workloads and are the first to be shed when the system reaches saturation. Creating only `batch-sheddable` is enough: requests that name no objective run at priority 0, which already ranks ahead of batch traffic. Create an objective such as `interactive-default` at priority 100 only to rank some clients above all other traffic.

10. Enable router flow control on the `LLMInferenceService`. Router flow control is off by default, and the `InferenceObjective` alone does not protect interactive traffic. Add an `EndpointPickerConfig` inline under `spec.router.scheduler.config.inline` on each `LLMInferenceService` that serves batch traffic. The inline configuration replaces the platform's default configuration rather than merging with it, so start from your existing configuration: keep its default scheduling plugins and the `metrics-data-source` plugin, and add the flow control settings:

    ```yaml
    apiVersion: llm-d.ai/v1
    kind: EndpointPickerConfig
    featureGates:
      - "flowControl"
    plugins:
      - type: round-robin-fairness-policy
      - type: global-strict-fairness-policy
      - type: slo-deadline-ordering-policy
      - type: utilization-detector
        parameters:
          queueDepthThreshold: 5
          kvCacheUtilThreshold: 0.8
    flowControl:
      maxBytes: 4294967296
      defaultRequestTTL: 30s
      priorityBands:
        - priority: 100
          maxBytes: 1073741824
          fairnessPolicyRef: round-robin-fairness-policy
          orderingPolicyRef: fcfs-ordering-policy
        - priority: -1
          maxBytes: 3221225472
          defaultRequestTTL: 120s
          fairnessPolicyRef: global-strict-fairness-policy
          orderingPolicyRef: slo-deadline-ordering-policy
      saturationDetector:
        pluginRef: utilization-detector
      enableEviction: true
    ```

    This configuration turns on the `flowControl` feature gate, adds a band for each priority, and uses `utilization-detector` to detect saturation. Keep each `defaultRequestTTL` well under the async processor's 5-minute request timeout; batch requests wait more cheaply in the batch gateway's own queue. `enableEviction: true` lets the router stop running batch requests when interactive traffic is blocked, and the async processor retries them. For an explanation of each setting, see the flow control overview.

    The `llm-d.ai/v1` API version requires llm-d router v1.0.0 or later. On earlier routers, use `llm-d.ai/v1alpha1` instead. Confirm the router version that your 3.6 release ships before you choose the value.

    For fair sharing between tenants, change the batch band's `fairnessPolicyRef` to `round-robin-fairness-policy`, and set `spec.processor.config.sendFairnessHeader: true` on the `LLMBatchGateway` so that each job's tenant ID is sent with its requests. The header has no effect while the batch band uses `global-strict-fairness-policy`.

11. Create an `LLMBatchGateway` custom resource to deploy the batch gateway components. Save the following YAML to a file named `llm-batch-gateway.yaml`. This example uses the PostgreSQL transport:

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
        modelGateways:
          <llmisvc_name>:
            inferencePoolName: <inference_pool_name>
            inferenceObjective: batch-sheddable
        asyncConfig:
          resultPollTimeout: 30s
          inferenceGateway:
            url: http://batch-internal-gateway.openshift-ingress.svc.cluster.local/<llmisvc_namespace>/<llmisvc_name>
          prometheusURL: http://<prometheus_service>.<prometheus_namespace>.svc.cluster.local:9090
          sql:
            pollIntervalMs: 1000
            batchSize: 10
            queuesConfig:
              - name: "llm-d-async:requests:<inference_pool_name>"
                workerPoolID: default
                gateType: prometheus-budget
                gateParams:
                  pool: <inference_pool_name>
                  max_concurrency: "<requests_per_full_pod>"
                  baseline: "0.05"
      gc:
        interval: 30m
      tls:
        enabled: true
        certManager:
          issuerName: <cluster_issuer_name>
          issuerKind: ClusterIssuer
          dnsNames:
            - batch-gateway-apiserver
            - batch-gateway-apiserver.<batch_gateway_namespace>.svc.cluster.local
            - localhost
    ```

    ```bash
    oc apply -f llm-batch-gateway.yaml
    ```

    The BatchGateway Operator deploys the API server, core processor `StatefulSet`, async processor `Deployment`, and garbage collector. Configure the dispatch gate and transport as follows:

    `prometheusURL`
    :   `prometheusURL` is required for the `prometheus-budget` gate; the operator rejects the gate without it. In 3.6 the async processor cannot send a bearer token or trust a custom CA, so it cannot use OpenShift's built-in monitoring. Point it at a Prometheus instance that requires no token, for example a dedicated instance in the model namespace that scrapes the llm-d router and the model servers.

    `max_concurrency`
    :   Set `max_concurrency` to the load at which one model-server pod is full. The gate closes once load reaches `max_concurrency × (1 − baseline)` for each ready pod, where `baseline` defaults to 5%. If the value is too high, the gate never closes; if it is too low, the gate blocks batch traffic while the model still has capacity. The default is `100`.

    `batchSize`
    :   Optional. Size `batchSize` to at least `workers × pollIntervalMs ÷ average request time`.

    `sql.maxConnections`
    :   `sql.maxConnections` is optional and defaults to 8 connections for each processor replica.

    `issuerName`
    :   Set `issuerName` to a `ClusterIssuer` that exists in your cluster.

    Redis transport
    :   To use the Redis transport instead, replace `asyncConfig.sql` with `asyncConfig.redis` and keep `redis-url` in `batch-gateway-secrets`.

    Filesystem storage
    :   To use filesystem storage instead of S3, replace `fileStorage.s3` with `fileStorage.fs.claimName` and `basePath`; the `PersistentVolumeClaim` must have `ReadWriteMany` access mode.

    `apiServer.config.batchAPI.passThroughHeaders` ensures the processor forwards the end user's bearer token on inference calls; without it, model-level authorization checks fail.

    !!! note
        Earlier releases configured `processor.globalInferenceGateway` and `processor.config.inferenceObjective` directly. Red Hat OpenShift AI 3.6 requires `processor.asyncConfig` with exactly one of `redis` or `sql`, and moves the inference objective to `processor.modelGateways.<model-id>.inferenceObjective`. The 3.6 operator no longer has the `globalInferenceGateway` field and rejects `dispatchMode: sync`.

12. Expose the external Batch API. If the installed operator supports `spec.httpRoute`, prefer the operator-managed route:

    ```yaml
    spec:
      httpRoute:
        enabled: true
        parentRefs:
          - name: <external_gateway_name>
            namespace: <gateway_namespace>
    ```

    If the installed operator does not yet support `spec.httpRoute`, create the route manually instead:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: HTTPRoute
    metadata:
      name: batch-api-route
      namespace: <batch_gateway_namespace>
    spec:
      parentRefs:
        - name: <external_gateway_name>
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

    ```bash
    oc apply -f batch-api-route.yaml
    ```

    `<gateway_namespace>` is typically `openshift-ingress`. Use exactly one of the two approaches.

13. Optional: apply an `AuthPolicy` and `RateLimitPolicy` for the batch API routes:

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: AuthPolicy
    metadata:
      name: batch-api-authpolicy
      namespace: <batch_gateway_namespace>
    spec:
      targetRef:
        group: gateway.networking.k8s.io
        kind: HTTPRoute
        name: batch-api-route
      rules:
        authentication:
          "kubernetes-token":
            kubernetesTokenReview:
              audiences:
                - "https://kubernetes.default.svc"
        response:
          success:
            headers:
              "X-MaaS-Username":
                plain:
                  selector: auth.identity.user.username
    ```

    ```yaml
    apiVersion: kuadrant.io/v1
    kind: RateLimitPolicy
    metadata:
      name: batch-rate-limit
      namespace: <batch_gateway_namespace>
    spec:
      targetRef:
        group: gateway.networking.k8s.io
        kind: HTTPRoute
        name: batch-api-route
      limits:
        "per-user":
          rates:
            - limit: 20
              window: 1m
          counters:
            - auth.identity.user.username
    ```

    ```bash
    oc apply -f batch-api-authpolicy.yaml
    oc apply -f batch-rate-limit-policy.yaml
    ```

    The batch API `AuthPolicy` performs authentication only. Model-level authorization is enforced by the `batch-llm-authpolicy` on the internal gateway when the processor forwards inference requests.


## Verification

1.  Verify that the batch gateway pods are running:

    ```bash
    oc get pods -n <batch_gateway_namespace>
    ```

    The output shows pods for the API server, core processor `StatefulSet`, async processor `Deployment`, and garbage collector in `Running` status.

2.  Submit a test batch job to verify the subsystem is functioning: create a test JSONL input file, upload it through `/v1/files`, create a batch job through `/v1/batches` referencing the returned `file_id`, and poll the batch until it reaches `completed`. See the procedure for submitting and monitoring a batch inference job for the full sequence.
