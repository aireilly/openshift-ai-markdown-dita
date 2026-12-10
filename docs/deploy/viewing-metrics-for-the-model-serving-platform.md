---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View model-serving runtime metrics for the model serving platform {#viewing-metrics-for-the-model-serving-platform}

When a cluster administrator has configured monitoring for the model serving platform, non-admin users can use the OpenShift web console to view model-serving runtime metrics for the KServe component.

## Prerequisites

-   A cluster administrator has configured monitoring for the model serving platform.
-   You have been assigned the `monitoring-rules-view` role. For more information, see [Granting users permission to configure monitoring for user-defined projects](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/monitoring/configuring-user-workload-monitoring#granting-users-permission-to-monitor-user-defined-projects_preparing-to-configure-the-monitoring-stack-uwm).
-   You are familiar with how to monitor project metrics in the OpenShift web console. For more information, see [Monitoring your project metrics](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/building_applications/odc-monitoring-project-and-application-metrics-using-developer-perspective#odc-monitoring-your-project-metrics_monitoring-project-and-application-metrics-using-developer-perspective).

## Procedure

1.  Log in to the OpenShift web console.

2.  Switch to the **Developer** perspective.

3.  In the left menu, click **Observe**.

4.  As described in [Monitoring your project metrics](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/building_applications/odc-monitoring-project-and-application-metrics-using-developer-perspective#odc-monitoring-your-project-metrics_monitoring-project-and-application-metrics-using-developer-perspective), use the web console to run queries for model-serving runtime metrics. You can also run queries for metrics that are related to OpenShift Service Mesh. Some examples are shown.

    1.  The following query displays the number of successful inference requests over a period of time for a model deployed with the vLLM runtime:

        ```
        sum(increase(vllm:request_success_total{namespace='${namespace}',model_name='${model_name}'}[${rate_interval}]))
        ```

        !!! note
            Certain vLLM metrics are available only after an inference request is processed by a deployed model. To generate and view these metrics, you must first make an inference request to the model.

    2.  The following query displays the number of successful inference requests over a period of time for a model deployed with the OpenVINO Model Server runtime:

        ```
        sum(increase(ovms_requests_success{namespace='${namespace}',name='${model_name}'}[${rate_interval}]))
        ```


## Additional resources

-   [OVMS metrics](https://docs.openvino.ai/2024/ovms_docs_metrics.html#available-metrics-families)
