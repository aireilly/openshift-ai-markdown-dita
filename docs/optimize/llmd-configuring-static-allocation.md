---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configuring static allocation {#llmd-configuring-static-allocation}

Configure a fixed number of replicas for `LLMInferenceService` workloads. Static allocation does not create autoscaling resources.

## Prerequisites

Static allocation does not require additional components.

## Procedure

1.  If `spec.scaling` is set, remove it. For disaggregated deployments, also remove `spec.prefill.scaling` if it is set. A workload cannot set both `replicas` and `scaling`.

    When `scaling` is removed from a running service, the controller deletes the `ScaledObject` resource that it created, and KEDA deletes the associated HPA.

2.  Set `spec.replicas`:

    ```yaml
    spec:
      replicas: 3
    ```

    For a standard deployment, this value is the number of model server replicas. For a disaggregated deployment, this value is the number of decode replicas. If `replicas` is not set, the workload runs one replica.

3.  For a disaggregated deployment, set the number of prefill replicas:

    ```yaml
    spec:
      replicas: 5          # decode
      prefill:
        replicas: 3        # prefill
    ```

    1.  `spec.replicas`: The fixed number of decode replicas.

    2.  `spec.prefill.replicas`: The fixed number of prefill replicas.


    Each value is applied independently.

4.  Apply the configuration:

    ```
    $ oc apply -f llm-inference-service.yaml
    ```


## Verification

1.  Verify the replica count of the model server workloads:

    ```
    $ oc get deployment -n llm-workloads granite-chat-kserve granite-chat-kserve-prefill
    ```

    Example output:

    ```
    NAME                          READY   UP-TO-DATE   AVAILABLE   AGE
    granite-chat-kserve           5/5     5            5           10m
    granite-chat-kserve-prefill   3/3     3            3           10m
    ```

    For multi-node deployments, verify the LeaderWorkerSet resources instead by running `oc get leaderworkerset -n llm-workloads`.

2.  Verify that no autoscaling resources exist for the service:

    ```
    $ oc get scaledobject,hpa -n llm-workloads
    ```

    The output does not include the `granite-chat-kserve-keda` or `keda-hpa-granite-chat-kserve-keda` resources.


## Next steps

To change capacity, update `spec.replicas` or `spec.prefill.replicas` and apply the configuration. Setting `replicas` to `0` stops all model server pods and releases their GPU resources. The workload remains at zero replicas until you increase the value.
