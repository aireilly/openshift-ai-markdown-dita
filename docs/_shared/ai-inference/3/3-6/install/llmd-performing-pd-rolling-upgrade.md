---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Perform a rolling upgrade of a prefill-decode deployment {#llmd-performing-pd-rolling-upgrade}

You can upgrade the model, vLLM image, or vLLM configuration of a running prefill-decode `LLMInferenceService` with a rolling update, and keep serving inference requests while old and new pods coexist.

## Prerequisites

-   You have a running disaggregated prefill-decode `LLMInferenceService` deployment.
-   You have configured revision-aware routing for the service. For more information, see [Configure revision-aware routing for prefill-decode rolling upgrades](llmd-configuring-pd-revision-aware-routing.md).
-   You have installed the Kubernetes CLI \(`kubectl`\). On OpenShift Container Platform, you can use the OpenShift CLI \(`oc`\) instead.

## About this task

The procedure is the same on every platform that supports prefill-decode disaggregation. Any change to the prefill or decode pod templates creates a new revision for both roles, so the rollout replaces the pods of both roles. Revision-aware routing sends each request to a prefill pod and a decode pod from the same revision until the old pods are gone.

## Procedure

1.  Display the current revision and rollout settings of the service by running the following command:

    ```bash
    $ kubectl get llmisvc <llmisvc_name> -n <namespace> -o jsonpath='{.spec.rolloutStrategy}{"\n"}{.spec.prefill.rolloutStrategy}{"\n"}'
    ```

    If the output is empty, the workload defaults apply.

2.  Optional: Set the rollout pace for each role in the `LLMInferenceService` CR, for example for a deployment with 2 prefill pods and 2 decode pods. For a description of the fields, see [Prefill-decode rolling update settings](llmd-pd-rolling-update-settings.md).

    ```yaml
    spec:
      replicas: 2
      rolloutStrategy:
        maxUnavailable: 0
        maxSurge: 1
      prefill:
        replicas: 2
        rolloutStrategy:
          maxUnavailable: 0
          maxSurge: 1
    ```

    With `maxUnavailable: 0`, each role keeps its full ready capacity during the rollout. This requires enough free GPUs for one extra pod for each role.

3.  Apply the model, image, or configuration change to the `LLMInferenceService` CR, and apply the CR by running the following command:

    ```bash
    $ kubectl apply -f <llmisvc_file>
    ```

4.  Monitor the rollout by running the following command:

    ```bash
    $ kubectl get pods -n <namespace> -l app.kubernetes.io/name=<llmisvc_name> -L serving.kserve.io/llmisvc-revision,llm-d.ai/role -w
    ```

    New pods appear with a new `serving.kserve.io/llmisvc-revision` value. The new revision receives traffic only after it has at least one ready prefill pod and one ready decode pod.

5.  Optional: Watch the traffic share move from the old revision to the new revision by querying the following metric from the scheduler pod metrics endpoint:

    ```text
    llm_d_epp_disaggregatedset_revision_gating_share
    ```

    The metric reports a share from `0` to `1` for each revision. An incomplete revision reports `0`.


## Verification

1.  Check that all pods run the new revision by running the following command:

    ```bash
    $ kubectl get pods -n <namespace> -l app.kubernetes.io/name=<llmisvc_name> -L serving.kserve.io/llmisvc-revision,llm-d.ai/role
    ```

    Every prefill and decode pod shows the same, new revision value.

2.  Check that the service reports `READY` as `True` by running the following command:

    ```bash
    $ kubectl get llmisvc <llmisvc_name> -n <namespace>
    ```

3.  Check that no request failed because its revision had no endpoint by querying the following metric from the scheduler pod metrics endpoint:

    ```text
    llm_d_epp_disaggregatedset_strict_revision_no_match_total
    ```

    The counter should not increase during the rollout.
