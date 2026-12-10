---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MaaS configuration {#maas-configuration}

To enable Models-as-a-Service \(MaaS\), you must configure the `DataScienceCluster` custom resource.

Set the following fields in the `DataScienceCluster` custom resource:

```yaml
spec:
  components:
    aigateway:
      managementState: Managed
      modelsAsAService:
        managementState: Managed
```

where:

`aigateway.managementState`
:   Specifies that the AI Gateway Operator is enabled.

`aigateway.modelsAsAService.managementState`
:   Specifies that the MaaS controller and supporting resources are enabled.

!!! important
    In OpenShift AI 3.5, the MaaS configuration moved from `spec.components.kserve.modelsAsService` to `spec.components.aigateway.modelsAsAService`. The `kserve.modelsAsService` field is deprecated and will be removed in a future release.

    For fresh installations of OpenShift AI 3.5 or later, use the configuration shown above.

    For upgrades from OpenShift AI 3.4 where MaaS was enabled under `kserve.modelsAsService`:

    -   No action is required. The deprecated field continues to work automatically through OpenShift AI 3.6.
    -   To explicitly migrate to the new configuration: Enable both `aigateway.managementState` and `aigateway.modelsAsAService.managementState` as shown above, then set `kserve.modelsAsService.managementState` to `Removed`.
    -   After you set `kserve.modelsAsService.managementState` to `Removed`, you cannot re-enable it. MaaS must be enabled under `aigateway.modelsAsAService` instead.
    -   MaaS is no longer configured under the kserve component. You do not need KServe enabled to deploy the MaaS control plane. You still need KServe if you deploy on-cluster models with `LLMInferenceService` or `InferenceService`. KServe is not required if you use MaaS only with external models.

## Additional resources

-   [Dashboard configuration for Models-as-a-Service](maas-dashboard-configuration.md)
