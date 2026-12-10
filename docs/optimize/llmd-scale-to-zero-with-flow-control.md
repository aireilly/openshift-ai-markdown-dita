---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configuring scale-to-zero and scale-from-zero with flow control {#llmd-scale-to-zero-with-flow-control}

Configure an `LLMInferenceService` workload to scale to zero replicas during idle periods and to scale up from zero when requests arrive. Scale-to-zero releases GPU resources while the service is not in use.

## Prerequisites

-   KEDA autoscaling is available, as described in *Configuring KEDA autoscaling*.
-   Flow control is enabled on the scheduler \(Endpoint Picker\). For more information, see *Managing mixed workloads with priority queuing*.

## About this task

**Scale-to-zero**: To enable scale-to-zero, set `spec.scaling.keda.idleReplicaCount` to `0`. The value of `idleReplicaCount` must be less than `minReplicas`, and `minReplicas` must be set. The `minReplicas` field does not accept `0`. When the trigger reports a value that does not exceed its `activationThreshold` for the duration of `cooldownPeriod`, KEDA scales the workload to zero replicas.

**Scale-from-zero**: At zero replicas, no model server pods are running, so metrics that model server pods emit are not available. A trigger on those metrics cannot initiate a scale-up from zero. The Endpoint Picker \(EPP\) continues to run when the model server is at zero replicas. With flow control enabled, the EPP holds incoming requests in a queue and reports the queue size in the `llm_d_epp_flow_control_queue_size` metric. When a request is queued, the metric value exceeds `activationThreshold`. KEDA scales the workload directly from zero to `minReplicas`, and the EPP dispatches the queued requests when the model server is ready. The EPP metric is filtered by `inference_pool="<name>-inference-pool"`, which is the name of the InferencePool that the controller creates. If you reference an existing InferencePool through `spec.router.scheduler.pool.ref`, use the name of that InferencePool instead.

**Combining the queue trigger with a running requests trigger**: The queue metric counts only requests that are waiting for capacity. When the available replicas can process all incoming requests, the queue size is `0`, even while requests are being processed. As a result, a configuration that uses only the queue trigger has the following characteristics: under steady load, the HPA reduces the replica count toward `minReplicas`, and KEDA can scale the workload to zero after `cooldownPeriod` while long-running requests are still being processed, unless `cooldownPeriod` exceeds the longest expected request duration. To address these characteristics, you can add a second Prometheus trigger on the vLLM running requests metric \(`vllm:num_requests_running`\), as described in *Configuring KEDA autoscaling*, to the same `triggers` list. When multiple triggers are configured, the workload is active while at least one trigger is active, and the HPA uses the highest replica count calculated across all triggers. With both triggers configured, the queue trigger initiates the scale-up from zero because it is the only metric available at zero replicas, and the running requests trigger keeps the workload active during request processing. KEDA scales the workload to zero only after both metrics have reported `0` for the duration of `cooldownPeriod`.

## Procedure

1.  Set the replica range and enable scale-to-zero:

    ```yaml
    spec:
      scaling:
        minReplicas: 1
        maxReplicas: 10
        keda:
          idleReplicaCount: 0
    ```

2.  Configure the polling and cooldown settings:

    ```yaml
    spec:
      scaling:
        keda:
          pollingInterval: 5
          cooldownPeriod: 300
          initialCooldownPeriod: 600
    ```

    1.  `pollingInterval`: A short interval reduces the time that KEDA requires to detect a queued request while the workload is at zero replicas.

    2.  `cooldownPeriod`: The period during which the queue must remain empty before KEDA scales the workload to zero. Set this value higher than the longest expected request duration. For LLM workloads, use a value between 300 and 600 seconds.

    3.  `initialCooldownPeriod`: Set this value to at least the model load time.

3.  Add the EPP flow control queue trigger:

    ```yaml
    spec:
      scaling:
        keda:
          triggers:
          - type: prometheus
            metadata:
              serverAddress: https://thanos-querier.openshift-monitoring.svc.cluster.local:9092
              namespace: llm-workloads
              query: sum(llm_d_epp_flow_control_queue_size{inference_pool="granite-chat-inference-pool"})
              threshold: "1"
              activationThreshold: "0"
              authModes: bearer
            authenticationRef:
              name: inference-prometheus-auth
    ```

    1.  `threshold: "1"`: Targets approximately 1 queued request per replica. A queue size of 6 results in 6 replicas, within the range of `minReplicas` and `maxReplicas`.

    2.  `activationThreshold: "0"`: Scales the workload up from zero when the queue size is greater than `0`.

    3.  OpenShift AI automatically creates the `inference-prometheus-auth` `TriggerAuthentication` resource when you apply this configuration.


    > **Note:** The queue size is `0` whenever the available replicas can process all incoming requests, including while requests are being processed. Set `cooldownPeriod` higher than the longest expected request duration, so that the workload does not scale to zero while requests are still being processed. Alternatively, add a running requests trigger, as described in the *Combining the queue trigger with a running requests trigger* section above.

4.  Optional: Configure fallback behavior:

    ```yaml
    spec:
      scaling:
        keda:
          fallback:
            failureThreshold: 3
            replicas: 2
            behavior: currentReplicasIfHigher
    ```

    If Prometheus is unavailable for 3 consecutive polling intervals, KEDA maintains 2 replicas or the current replica count, whichever is higher. This prevents the workload from remaining at zero replicas during a metrics outage.

5.  Apply the configuration:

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
          idleReplicaCount: 0
          pollingInterval: 5
          cooldownPeriod: 300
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
              query: sum(llm_d_epp_flow_control_queue_size{inference_pool="granite-chat-inference-pool"})
              threshold: "1"
              activationThreshold: "0"
              authModes: bearer
            authenticationRef:
              name: inference-prometheus-auth
      # router, template, and other fields omitted
    ```

    This configuration results in the following behavior:

    1.  **At zero replicas**: When a request is queued, KEDA scales the workload to `minReplicas` \(1\).

    2.  **While active**: The HPA targets approximately 1 queued request per replica, up to 10 replicas.

    3.  **Scale-to-zero**: After the queue has been empty for 300 seconds, KEDA scales the workload to zero.


## Verification

1.  While the service is idle, verify that the workload scales to zero after the cooldown period:

    ```
    $ oc get deployment granite-chat-kserve -n llm-workloads
    ```

    Example output:

    ```
    NAME                  READY   UP-TO-DATE   AVAILABLE   AGE
    granite-chat-kserve   0/0     0            0           30m
    ```

2.  Verify that the `ScaledObject` resource is inactive:

    ```
    $ oc get scaledobject granite-chat-kserve-keda -n llm-workloads
    ```

    The `ACTIVE` column displays `False`. The `MIN` column displays the value of `minReplicas`, not `0`.

3.  Send a request to the service, and verify that the workload scales up from zero:

    ```
    $ oc get deployment granite-chat-kserve -n llm-workloads -w
    ```

    The `READY` column changes from `0/0` to `1/1` when the model server is ready. The request is processed after the model has loaded.


## Next steps

-   **Cold-start latency**: The first request after a scale-up from zero waits for pod scheduling, image pull, and model download and loading. This can take several minutes for large models. For services that cannot tolerate this delay, do not set `idleReplicaCount`. See *Configuring KEDA autoscaling*.
-   **Request timeouts**: Configure client and gateway timeouts to exceed the expected cold-start time, so that queued requests are not rejected before the model server is ready.
-   To configure scale-to-zero for a disaggregated prefill/decode deployment, see *Configuring scale-to-zero for a disaggregated prefill/decode deployment*.
