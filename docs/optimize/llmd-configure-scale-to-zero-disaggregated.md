---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configuring scale-to-zero for a disaggregated prefill/decode deployment {#llmd-configure-scale-to-zero-disaggregated}

Configure scale-to-zero on both the decode and prefill workloads of a disaggregated `LLMInferenceService` deployment so that all model server pods are released during idle periods.

## Prerequisites

-   Scale-to-zero is configured on a standard deployment, as described in *Configuring scale-to-zero and scale-from-zero with flow control*.
-   The `LLMInferenceService` resource uses a disaggregated prefill/decode deployment.

## About this task

In a disaggregated deployment, configure scale-to-zero on both the decode workload \(`spec.scaling`\) and the prefill workload \(`spec.prefill.scaling`\). Each workload has its own `ScaledObject` resource.

The EPP queue metric is reported for the InferencePool as a whole, so both workloads use the same queue trigger. When a request is queued, both workloads scale up from zero. Use a different `threshold` value for each workload to reflect the capacity of its replicas.

Use the same `cooldownPeriod` value for both workloads, so that both workloads scale to zero and from zero together.

If you combine the queue trigger with a running requests trigger in a disaggregated deployment, filter the running requests metric for each workload by pod name, as described in *Configuring KEDA autoscaling for a disaggregated prefill/decode deployment*, so that each workload remains active only while its own pods are processing requests.

## Procedure

1.  Configure `spec.scaling` for the decode workload and `spec.prefill.scaling` for the prefill workload, with `idleReplicaCount: 0` on each:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: granite-chat
      namespace: llm-workloads
    spec:
      # Decode workload
      scaling:
        minReplicas: 1
        maxReplicas: 8
        keda:
          idleReplicaCount: 0
          pollingInterval: 5
          cooldownPeriod: 300
          initialCooldownPeriod: 600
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
      # Prefill workload
      prefill:
        scaling:
          minReplicas: 1
          maxReplicas: 4
          keda:
            idleReplicaCount: 0
            pollingInterval: 5
            cooldownPeriod: 300
            initialCooldownPeriod: 600
            triggers:
            - type: prometheus
              metadata:
                serverAddress: https://thanos-querier.openshift-monitoring.svc.cluster.local:9092
                namespace: llm-workloads
                query: sum(llm_d_epp_flow_control_queue_size{inference_pool="granite-chat-inference-pool"})
                threshold: "2"
                activationThreshold: "0"
                authModes: bearer
              authenticationRef:
                name: inference-prometheus-auth
      # model, router, template, and other fields omitted
    ```

    This configuration results in the following behavior:

    1.  **At zero replicas**: When a request is queued at the EPP, both workloads scale up from zero to their `minReplicas` value.

    2.  **While active**: The decode workload targets approximately 1 queued request per replica, up to 8 replicas. The prefill workload targets approximately 2 queued requests per replica, up to 4 replicas.

    3.  **Scale-to-zero**: After the queue has been empty for 300 seconds, both workloads scale to zero.

2.  Apply the configuration:

    ```
    $ oc apply -f llm-inference-service.yaml
    ```


## Verification

1.  While the service is idle, verify that both workloads scale to zero after the cooldown period:

    ```
    $ oc get deployment -n llm-workloads granite-chat-kserve granite-chat-kserve-prefill
    ```

    Example output:

    ```
    NAME                          READY   UP-TO-DATE   AVAILABLE   AGE
    granite-chat-kserve           0/0     0            0           30m
    granite-chat-kserve-prefill   0/0     0            0           30m
    ```

2.  Verify that both `ScaledObject` resources are inactive:

    ```
    $ oc get scaledobject -n llm-workloads
    ```

    Both resources show `ACTIVE: False`.

3.  Send a request to the service, and verify that both workloads scale up from zero:

    ```
    $ oc get deployment -n llm-workloads -w
    ```

    Both deployments change from `0/0` to their `minReplicas` value when the model servers are ready.
