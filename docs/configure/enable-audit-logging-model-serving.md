---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure audit logging for model serving {#enable-audit-logging-for-model-serving}

Configure audit logging for `InferenceService` workloads by specifying the audit logging setting in the Data Science Cluster \(DSC\) kserve component configuration.

## Prerequisites

-   You have Red Hat OpenShift AI 3.6 or later is installed
-   You have the KServe component is enabled in the DSC
-   You have cluster-admin access to edit the DSC
-   You have at least one `InferenceService` workload that is deployed with an OpenShift Route in Standard mode with authentication enabled

## About this task

Configuring audit logging in the DSC kserve component configuration turns on OCSF-formatted audit logging for new auth protected `InferenceService` workloads exposed via OpenShift Routes. The `odh-kube-rbac-proxy` sidecar of each `InferenceService` deployment emits the audit events. For the full mechanism, see *How audit logging works for model serving*.

This setting is independent of the audit logging setting for `LLMInferenceService` workloads: one DSC edit cannot enable both, and enabling audit logging for one workload type does not enable it for the other. Configure the setting that matches the workloads you deploy.

You can override the platform default for individual `InferenceService` workloads; see *Override audit logging for an individual InferenceService*.

## Procedure

1.  Find the name of the Data Science Cluster:

    ```bash
    oc get dsc
    ```

    The output shows the DSC name, typically `default`.

2.  Edit the DSC and enable audit logging in the kserve component configuration:

    ```bash
    oc edit dsc <name>
    ```

    ```yaml
    spec:
      components:
        kserve:
          enableAuditLogging: true
    ```

3.  Verify that the setting was reconciled into the kserve configuration:

    ```bash
    oc get configmap kserve-config -n redhat-ods-applications -o yaml | grep -i audit
    ```

    The output shows the audit logging setting that the rhods-operator wrote into the `kserve-config` ConfigMap in the KServe controller namespace, `redhat-ods-applications` by default. If it does not appear, check the rhods-operator logs for reconciliation errors.

4.  Verify that the KServe controller propagated the configuration to the `odh-kube-rbac-proxy` sidecar:

    ```bash
    oc get deploy <inferenceservice-name>-predictor -n <namespace> -o jsonpath='{.spec.template.spec.containers[?(@.name=="odh-kube-rbac-proxy")].args}'
    ```

    The output contains `--audit-log-profile=metadata`. Existing `InferenceService` deployments pick up the setting when the KServe controller reconciles them.

5.  Send a test request to an authenticated `InferenceService` endpoint with a bearer token, and verify that OCSF events appear in the sidecar logs:

    ```bash
    oc logs -n <namespace> <inferenceservice-pod> -c odh-kube-rbac-proxy --tail=20
    ```

    The records are structured JSON in the OCSF API Activity format, containing the authenticated client identity, the `InferenceService` name and namespace, the request method and path, and the response status code.


## Verification

Audit logging is enabled for `InferenceService` workloads. Each authenticated request to a Route-exposed `InferenceService` endpoint produces an OCSF-formatted audit record on the `odh-kube-rbac-proxy` sidecar stdout. To retrieve the records, see *Viewing audit logs from the CLI*.

## Next steps

For the fields that appear in the audit records, see *Audit log field reference for model serving*. To disable or enable audit logging for individual `InferenceService` workloads, see *Override audit logging for an individual InferenceService*.
