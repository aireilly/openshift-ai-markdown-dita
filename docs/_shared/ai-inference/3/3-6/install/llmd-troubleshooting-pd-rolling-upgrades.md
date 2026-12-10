---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Troubleshoot prefill-decode rolling upgrades {#llmd-troubleshooting-pd-rolling-upgrades}

You can diagnose a prefill-decode rolling upgrade that stops progressing, or that fails inference requests while old and new pods coexist, by checking the rollout settings, the pod revisions, and the endpoint picker \(EPP\) metrics.

## Prerequisites

-   You have installed the Kubernetes CLI \(`kubectl`\). On OpenShift Container Platform, you can use the OpenShift CLI \(`oc`\) instead.
-   You have access to the metrics endpoint of the scheduler pod for the service.

## Procedure

1.  If the rollout stops progressing, check for new pods that cannot be scheduled by running the following command:

    ```bash
    $ kubectl get pods -n <namespace> -l app.kubernetes.io/name=<llmisvc_name> -L serving.kserve.io/llmisvc-revision,llm-d.ai/role
    ```

    A new pod in the `Pending` state usually waits for a free GPU. Describe the pod to read its scheduling events:

    ```bash
    $ kubectl describe pod <pod_name> -n <namespace>
    ```

    If the events report insufficient GPU resources, either free GPU capacity or set `maxSurge: 0` and `maxUnavailable: 1` for the role.

2.  Check the rollout settings of both roles by running the following command:

    ```bash
    $ kubectl get llmisvc <llmisvc_name> -n <namespace> -o jsonpath='{.spec.rolloutStrategy}{"\n"}{.spec.prefill.rolloutStrategy}{"\n"}'
    ```

    The new revision receives traffic only after both roles have a ready pod. A role that cannot add or replace a pod holds back traffic to the new revision.

3.  If requests fail during the rollout, check that the prefill and decode pods carry the `serving.kserve.io/llmisvc-revision` label by running the following command:

    ```bash
    $ kubectl get pods -n <namespace> -l app.kubernetes.io/name=<llmisvc_name> -L serving.kserve.io/llmisvc-revision,llm-d.ai/role
    ```

    If the column is empty, the service uses presets from an earlier release that do not supply the label. Without the label, the screener cannot separate the revisions.

4.  Check that the EPP configuration includes the `disaggregatedset-rollout-screener` plugin in its top-level `plugins` list, with `requiredRoles` set to `prefill` and `decode`, by running the following command:

    ```bash
    $ kubectl get llmisvc <llmisvc_name> -n <namespace> -o jsonpath='{.spec.router.scheduler.config.inline}'
    ```

    If the scheduler pod is not ready, read its logs for configuration errors:

    ```bash
    $ kubectl logs deployment/<llmisvc_name>-kserve-router-scheduler -n <namespace>
    ```


## Verification

-   Check that the rollout completes, and that every prefill and decode pod shows the same revision value.
