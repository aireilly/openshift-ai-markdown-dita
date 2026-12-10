---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Dashboard configuration for Models-as-a-Service {#maas-dashboard-configuration}

To access Models-as-a-Service \(MaaS\) features in the OpenShift AI dashboard, you must enable the required dashboard configuration flags in the `OdhDashboardConfig` custom resource.

-   Set `spec.dashboardConfig.modelAsService` to `true` in the `OdhDashboardConfig` custom resource.

To access MaaS user-facing features in the dashboard:

-   Set `spec.components.ogx.managementState` to `Managed` in the `DataScienceCluster` custom resource.
-   Set `spec.dashboardConfig.genAiStudio` to `true` in the `OdhDashboardConfig` custom resource.

To view external model endpoints in the dashboard:

-   Set `spec.dashboardConfig.externalModels` to `true` in the `OdhDashboardConfig` custom resource. External models is a Technology Preview feature.

## Additional resources

-   [Observability configuration for Models-as-a-Service](maas-observability-configuration.md)
