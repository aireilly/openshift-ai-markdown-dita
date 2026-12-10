---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Platform and Operator prerequisites for Models-as-a-Service {#maas-prerequisites}

Before deploying Models-as-a-Service \(MaaS\) in Red Hat OpenShift AI, verify that your cluster has the required platform components, Operators, and infrastructure resources.

**Platform and access requirements:**

-   You have a cluster with OpenShift version 4.19.9 or later.
-   You have cluster administrator access to install Operators and create cluster-scoped resources.
-   Your cluster has a functional ingress controller with valid TLS certificates for external access.
-   You have installed OpenShift CLI \(`oc`\).

**Operator requirements:**

-   You have installed Red Hat OpenShift AI 3.5 or later.
-   You have enabled distributed inference with llm-d, including authentication for LLM Inference Service.
-   You have installed the Red Hat Connectivity Link Operator version 1.4.x to the `openshift-operators` namespace and created a `Kuadrant` custom resource in the `kuadrant-system` namespace with ready status.
-   If you plan to use vLLM runtime with Models-as-a-Service, you have set `spec.dashboardConfig.vLLMDeploymentOnMaaS` to `true` in the `OdhDashboardConfig` custom resource. vLLM runtime for Models-as-a-Service is available as a Technology Preview feature. For more information, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

To install the required operator subscriptions using example manifests and scripts, see [Prerequisites](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/01-prerequisites.html) in the Models-as-a-Service companion guide.

**Infrastructure requirements:**

-   You have created a `DataScienceCluster` resource with both AI Gateway and MaaS controller enabled:
    -   `spec.components.aigateway.managementState: Managed`
    -   `spec.components.aigateway.modelsAsAService.managementState: Managed`

        For more information, see [MaaS configuration](maas-configuration.md).

        !!! note
            If you are upgrading from OpenShift AI 3.3 or 3.4 where MaaS was enabled under `spec.components.kserve.modelsAsService`, see [MaaS configuration](maas-configuration.md) for migration guidance.

-   You have enabled User Workload Monitoring on your OpenShift cluster. User Workload Monitoring is required for MaaS to collect and expose usage metrics for token consumption, request counts, and rate limiting. Without User Workload Monitoring enabled, the MaaS installation shows a `Degraded` status. For information about enabling User Workload Monitoring, see [Enabling monitoring for user-defined projects](https://docs.redhat.com/en/documentation/monitoring_stack_for_red_hat_openshift/4.20/html/configuring_user_workload_monitoring/preparing-to-configure-the-monitoring-stack-uwm#enabling-monitoring-for-user-defined-projects-uwm_preparing-to-configure-the-monitoring-stack-uwm).
-   You have deployed a PostgreSQL database instance, version 14 or later, that is reachable from the OpenShift cluster network. This database is required for API key lifecycle management. OpenShift AI does not provide a PostgreSQL database. You must provision and manage your own PostgreSQL instance.

To configure Kuadrant, Authorino, and User Workload Monitoring using example manifests and scripts, see [Platform configuration](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/02-platform-config.html) in the Models-as-a-Service companion guide.

## Additional resources

-   [Gateway requirements for Models-as-a-Service](maas-gateway-requirements.md)
-   [Models-as-a-Service companion guide](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/index.html)
-   [Enabling monitoring for user-defined projects](https://docs.redhat.com/en/documentation/monitoring_stack_for_red_hat_openshift/4.20/html/configuring_user_workload_monitoring/preparing-to-configure-the-monitoring-stack-uwm#enabling-monitoring-for-user-defined-projects-uwm_preparing-to-configure-the-monitoring-stack-uwm)
