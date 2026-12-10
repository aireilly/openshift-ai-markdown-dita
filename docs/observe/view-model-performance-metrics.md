---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View model performance metrics {#view-model-performance-metrics}

You can use the **Models** dashboard in OpenShift AI to monitor performance metrics for your deployed models, including latency, throughput, resource utilization, and request success rates. The dashboard displays metrics only for models deployed in namespaces that you have access to.

## Prerequisites

-   You have access to at least one namespace with deployed models in OpenShift AI.
-   A cluster administrator has enabled the monitoring metrics stack for OpenShift AI.

## Procedure

1.  In the OpenShift AI dashboard, click **Observe &amp; monitor** → **Dashboard** in the left navigation menu.

2.  Click the **Models** tab.

3.  Optional: To filter by specific model deployments, select one or more models from the **Model deployment** dropdown.

4.  Optional: To change the time range, select a value from the time range selector.

5.  Review the **Model deployments** table for an overview of all model deployments, including total requests, latency, error rate, and resource utilization.

6.  Review the **Performance metrics** section for time-series charts showing request queue length, replica count, latency, time to first token, token throughput, and request success rate.

7.  Review the **Response time distribution** chart for a breakdown of requests by response time categories.


## Verification

-   The **Model deployments** table lists model deployments from your accessible namespaces.
-   The **Performance metrics** charts display data for the selected model deployments and time range.

## Additional resources

-   [Models dashboard metrics](models-dashboard-metrics.md)
