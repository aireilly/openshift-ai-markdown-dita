---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View drift metrics for a model {#viewing-drift-metrics}

After you create data drift monitoring metrics, use the OpenShift web console to view and update the drift metrics that you configured.

## Prerequisites

-   You have been assigned the `monitoring-rules-view` role. For more information, see [Granting users permission to configure monitoring for user-defined projects](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/monitoring/configuring-user-workload-monitoring#granting-users-permission-to-configure-monitoring-for-user-defined-projects_preparing-to-configure-the-monitoring-stack-uwm).
-   You are familiar with how to monitor project metrics in the OpenShift web console. For more information, see [Monitoring your project metrics](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/building_applications/odc-monitoring-project-and-application-metrics-using-developer-perspective#odc-monitoring-your-project-metrics_monitoring-project-and-application-metrics-using-developer-perspective).

## Procedure

1.  Log in to the OpenShift web console.

2.  Switch to the **Developer** perspective.

3.  In the left menu, click **Observe**.

4.  As described in [Monitoring your project metrics](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/building_applications/odc-monitoring-project-and-application-metrics-using-developer-perspective#odc-monitoring-your-project-metrics_monitoring-project-and-application-metrics-using-developer-perspective), use the web console to run queries for `trustyai_*` metrics.
