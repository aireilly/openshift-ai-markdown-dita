---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configuring KEDA autoscaling {#llmd-configure-keda-autoscaling}

Configure KEDA autoscaling for an `LLMInferenceService` workload so that the number of model server replicas follows demand. This procedure configures autoscaling for a standard \(non-disaggregated\) deployment and does not scale to zero.

## Prerequisites

-   The Custom Metrics Autoscaler Operator is installed, and a `KedaController` resource exists.
-   Red Hat OpenShift AI is installed. No authentication setup is required for Prometheus triggers, because OpenShift AI creates the `TriggerAuthentication` resource automatically when you apply the autoscaling configuration.
-   The `LLMInferenceService` metrics are collected by OpenShift user workload monitoring.

## About this task

This procedure uses the vLLM metric `vllm:num_requests_running`, which reports the number of requests that each model server pod is processing. The workload scales between `minReplicas` and `maxReplicas` and does not scale to zero. To scale to zero during idle periods, see *Configuring scale-to-zero and scale-from-zero with flow control*.

Autoscaling is configured in the `spec.scaling` field of each workload:

-   `spec.scaling.minReplicas` \(default `1`, minimum `1`\) and `spec.scaling.maxReplicas` \(required\) define the replica range.
-   `spec.scaling.keda` contains the triggers and the KEDA settings: `pollingInterval`, `cooldownPeriod`, `initialCooldownPeriod`, `idleReplicaCount`, `fallback`, and `advanced`.

The KServe controller creates a `ScaledObject` resource named `<name>-kserve-keda` that targets the workload. The target is the Deployment `<name>-kserve` or, for multi-node deployments, the LeaderWorkerSet `<name>-kserve-mn`. KEDA then creates an HPA named `keda-hpa-<name>-kserve-keda`.

When the configuration includes a Prometheus trigger, OpenShift AI automatically creates a `TriggerAuthentication` resource named `inference-prometheus-auth`, together with its service account, secret, role, and role binding, in the namespace of the `LLMInferenceService` resource. Reference this resource in each Prometheus trigger as shown in the following procedure.

The `spec.replicas` and `spec.scaling` fields are mutually exclusive. Do not set `spec.replicas` on a workload that uses `spec.scaling`.

**Replica calculation**: The `query` field must return a single numeric value that represents the total across all pods. Use an aggregation such as `sum(...)`, not `avg(...)`. KEDA divides the query result by the current replica count before it compares the result with `threshold`. A query that uses `avg(...)` is therefore divided twice, which results in fewer replicas than required. The `threshold` field specifies the target value per replica. With `threshold: "10"`, a total of 35 running requests results in 4 replicas, within the range of `minReplicas` and `maxReplicas`. When multiple triggers are configured, the HPA uses the highest replica count calculated across all triggers.

## Procedure

1.  If `spec.replicas` is set on the workload, remove it.

2.  Define the replica range:

    ```yaml
    spec:
      scaling:
        minReplicas: 1
        maxReplicas: 10
    ```

3.  Add a Prometheus trigger on the vLLM running requests metric:

    ```yaml
    spec:
      scaling:
        keda:
          triggers:
          - type: prometheus
            metadata:
              serverAddress: https://thanos-querier.openshift-monitoring.svc.cluster.local:9092
              namespace: llm-workloads
              query: sum(vllm:num_requests_running{namespace="llm-workloads",model_name="<served-model-name>"})
              threshold: "10"
              authModes: bearer
            authenticationRef:
              name: inference-prometheus-auth
    ```

    1.  `serverAddress`: The Thanos Querier tenancy port, which restricts queries to the namespace specified in the `namespace` field.

    2.  `namespace`: The namespace of the `LLMInferenceService` resource.

    3.  `query`: The total number of running requests for the model. Set `model_name` to the served model name.

    4.  `threshold`: The target number of running requests per replica.

    5.  `authModes` and `authenticationRef`: Configure KEDA to authenticate with the `inference-prometheus-auth` `TriggerAuthentication` resource. You do not create this resource. OpenShift AI creates it automatically when you apply this configuration.

4.  Optional: Configure the polling and cooldown settings:

    ```yaml
    spec:
      scaling:
        keda:
          pollingInterval: 15
          initialCooldownPeriod: 600
    ```

    1.  `pollingInterval`: The interval, in seconds, at which KEDA evaluates the triggers.

    2.  `initialCooldownPeriod`: The period, in seconds, that KEDA waits after the `ScaledObject` resource is created before it evaluates triggers. Use this setting to allow time for the model to load.

5.  Optional: Configure fallback behavior for periods when Prometheus is unavailable:

    ```yaml
    spec:
      scaling:
        keda:
          fallback:
            failureThreshold: 3
            replicas: 2
            behavior: currentReplicasIfHigher
    ```

    After 3 consecutive failed polling intervals, KEDA maintains 2 replicas or the current replica count, whichever is higher.

6.  Optional: Configure HPA stabilization windows:

    ```yaml
    spec:
      scaling:
        keda:
          advanced:
            horizontalPodAutoscalerConfig:
              behavior:
                scaleUp:
                  stabilizationWindowSeconds: 30
                scaleDown:
                  stabilizationWindowSeconds: 300
    ```

    Do not set the `horizontalPodAutoscalerConfig.name` field. The controller manages the HPA name, and the API server rejects a configuration that sets this field.

7.  Apply the configuration:

    ```
    $ oc apply -f llm-inference-service.yaml
    ```

    The following example shows the complete configuration:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: granite-chat
      namespace: llm-workloads
    spec:
      model:
        uri: hf://ibm-granite/granite-3.3-8b-instruct
        name: ibm-granite/granite-3.3-8b-instruct
      scaling:
        minReplicas: 1
        maxReplicas: 10
        keda:
          pollingInterval: 15
          initialCooldownPeriod: 600
          fallback:
            failureThreshold: 3
            replicas: 2
            behavior: currentReplicasIfHigher
          triggers:
          - type: prometheus
            metadata:
              serverAddress: https://thanos-querier.openshift-monitoring.svc.cluster.local:9092
              namespace: llm-workloads
              query: sum(vllm:num_requests_running{namespace="llm-workloads",model_name="ibm-granite/granite-3.3-8b-instruct"})
              threshold: "10"
              authModes: bearer
            authenticationRef:
              name: inference-prometheus-auth
          advanced:
            horizontalPodAutoscalerConfig:
              behavior:
                scaleUp:
                  stabilizationWindowSeconds: 30
                scaleDown:
                  stabilizationWindowSeconds: 300
      # router, template, and other fields omitted
    ```


## Verification

1.  Verify that the `ScaledObject` resource exists:

    ```
    $ oc get scaledobject -n llm-workloads
    ```

    Example output:

    ```
    NAME                               SCALETARGETKIND      SCALETARGETNAME               MIN   MAX   READY   ACTIVE   FALLBACK   PAUSED   TRIGGERS     AUTHENTICATIONS             AGE
    granite-chat-kserve-keda           apps/v1.Deployment   granite-chat-kserve           1     10    True    True     False      False    prometheus   inference-prometheus-auth   2m
    ```

2.  Verify that the `ScaledObject` resource is ready:

    ```
    $ oc get scaledobject granite-chat-kserve-keda -n llm-workloads \
        -o jsonpath='{.status.conditions[?(@.type=="Ready")]}'
    ```

3.  Verify that KEDA created the HPA:

    ```
    $ oc get hpa -n llm-workloads
    ```

4.  Verify that the `TriggerAuthentication` resource was created:

    ```
    $ oc get triggerauthentication inference-prometheus-auth -n llm-workloads
    ```

5.  Verify the scaling conditions on the `LLMInferenceService` resource:

    ```
    $ oc get llminferenceservice granite-chat -n llm-workloads -o jsonpath='{.status.conditions}'
    ```


## Next steps

-   To configure autoscaling for a disaggregated prefill/decode deployment, see *Configuring KEDA autoscaling for a disaggregated prefill/decode deployment*.
-   To scale the workload to zero during idle periods, see *Configuring scale-to-zero and scale-from-zero with flow control*.
-   For details of each parameter, see *KEDA autoscaling parameter reference*.
