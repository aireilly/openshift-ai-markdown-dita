---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configuring KEDA autoscaling for a disaggregated prefill/decode deployment {#llmd-configure-keda-autoscaling-disaggregated}

Configure independent KEDA autoscaling for the decode and prefill workloads of a disaggregated `LLMInferenceService` deployment.

## Prerequisites

-   KEDA autoscaling is configured as described in *Configuring KEDA autoscaling*.
-   The `LLMInferenceService` resource uses a disaggregated prefill/decode deployment.

## About this task

In a disaggregated deployment, the decode workload and the prefill workload scale independently. Configure `spec.scaling` for the decode workload and `spec.prefill.scaling` for the prefill workload. The controller creates a separate `ScaledObject` resource for each workload:

| Workload | Configuration field | `ScaledObject` | Target |
|---|---|---|---|
| Decode | `spec.scaling` | `<name>-kserve-keda` | Deployment `<name>-kserve` |
| Prefill | `spec.prefill.scaling` | `<name>-kserve-prefill-keda` | Deployment `<name>-kserve-prefill` |

Both workloads must use `scaling.keda`. A workload that uses `scaling` cannot also set `replicas`. You can configure autoscaling for one workload and static allocation for the other.

**Replica calculation per workload**: Each trigger must count only the requests on its own workload. Filter the vLLM metric by the `pod` label, which contains the pod name. Pod names have the format `<deployment>-<hash>-<hash>`: decode pods are named `<name>-kserve-<hash>-<hash>`, and prefill pods are named `<name>-kserve-prefill-<hash>-<hash>`. Set each `threshold` value according to the capacity of the corresponding replicas. Prefill requests are typically shorter than decode requests, so a prefill replica can usually process more concurrent requests.

## Procedure

1.  Configure `spec.scaling` for the decode workload and `spec.prefill.scaling` for the prefill workload, using pod-name filters to count only workload-specific requests:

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
          pollingInterval: 15
          triggers:
          - type: prometheus
            metadata:
              serverAddress: https://thanos-querier.openshift-monitoring.svc.cluster.local:9092
              namespace: llm-workloads
              query: sum(vllm:num_requests_running{namespace="llm-workloads",pod=~"granite-chat-kserve-[a-z0-9]+-[a-z0-9]+"})
              threshold: "10"
              authModes: bearer
            authenticationRef:
              name: inference-prometheus-auth
      # Prefill workload
      prefill:
        scaling:
          minReplicas: 1
          maxReplicas: 4
          keda:
            pollingInterval: 15
            triggers:
            - type: prometheus
              metadata:
                serverAddress: https://thanos-querier.openshift-monitoring.svc.cluster.local:9092
                namespace: llm-workloads
                query: sum(vllm:num_requests_running{namespace="llm-workloads",pod=~"granite-chat-kserve-prefill-[a-z0-9]+-[a-z0-9]+"})
                threshold: "20"
                authModes: bearer
              authenticationRef:
                name: inference-prometheus-auth
      # model, router, template, and other fields omitted
    ```

    1.  The decode query matches pod names that contain exactly two segments after `granite-chat-kserve-`, which are the decode pods. Prometheus regular expressions match the full label value, so prefill pod names do not match.

    2.  The prefill query matches pod names that contain exactly two segments after `granite-chat-kserve-prefill-`, which are the prefill pods.


    For multi-node deployments, the workloads are LeaderWorkerSets and the pod names use a different format. Use `pod=~"granite-chat-kserve-mn-[0-9]+(-[0-9]+)?"` for decode and `pod=~"granite-chat-kserve-mn-prefill-[0-9]+(-[0-9]+)?"` for prefill.

2.  Apply the configuration:

    ```
    $ oc apply -f llm-inference-service.yaml
    ```


## Verification

1.  Verify that separate `ScaledObject` resources were created for each workload:

    ```
    $ oc get scaledobject -n llm-workloads
    ```

    Example output:

    ```
    NAME                               SCALETARGETKIND      SCALETARGETNAME               MIN   MAX   READY   ACTIVE   FALLBACK   PAUSED   TRIGGERS     AUTHENTICATIONS             AGE
    granite-chat-kserve-keda           apps/v1.Deployment   granite-chat-kserve           1     8     True    True     False      False    prometheus   inference-prometheus-auth   2m
    granite-chat-kserve-prefill-keda   apps/v1.Deployment   granite-chat-kserve-prefill   1     4     True    True     False      False    prometheus   inference-prometheus-auth   2m
    ```

2.  Verify that KEDA created an HPA for each workload:

    ```
    $ oc get hpa -n llm-workloads
    ```

    Example output:

    ```
    NAME                                        REFERENCE                                TARGETS      MINPODS   MAXPODS   REPLICAS   AGE
    keda-hpa-granite-chat-kserve-keda           Deployment/granite-chat-kserve           6/10 (avg)   1         8         2          2m
    keda-hpa-granite-chat-kserve-prefill-keda   Deployment/granite-chat-kserve-prefill   4/20 (avg)   1         4         1          2m
    ```

3.  Verify that the `TriggerAuthentication` resource was created:

    ```
    $ oc get triggerauthentication inference-prometheus-auth -n llm-workloads
    ```
