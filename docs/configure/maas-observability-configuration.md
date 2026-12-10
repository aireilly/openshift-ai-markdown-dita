---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Observability configuration for Models-as-a-Service {#maas-observability-configuration}

To enable the MaaS observability dashboard for usage monitoring, you must configure the following settings.

-   Set `spec.dashboardConfig.observabilityDashboard` to `true` in the `OdhDashboardConfig` custom resource.
-   Configure observability for OpenShift AI, including metrics storage in the `DSCInitialization` resource and the Cluster Observability Operator. For complete setup instructions, see [Managing observability](../observe/manage-platform-observability.md).

To install the Observability Operators and configure gateway telemetry using example manifests and scripts, see [Observability](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/07-observability.html) in the Models-as-a-Service companion guide.

!!! note
    The MaaS observability dashboard is a Technology Preview feature in Red Hat OpenShift AI. For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).
