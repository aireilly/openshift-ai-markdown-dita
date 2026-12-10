---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Monitor your model with metrics {#t-hhd-monitoring-model-metrics}

OpenShift AI provides a built-in observability dashboard for viewing model metrics. Metrics are also scraped and exposed through Prometheus, and can be used to create custom OpenShift dashboards.

## Prerequisites

-   You have deployed a model as described in [Deploy a model from the model catalog](t-hhd-deploying-a-model-from-the-catalog.dita).

## Procedure

1.  Navigate to the OpenShift AI dashboard and select **AI hub** &gt; **Models**.

2.  On the **Models** page, click the **Deployments** tab. Verify that you are in the correct project, and then click your deployed model.

    ![Click the model](../images/t-hhd-click-model.png)

3.  The following model metrics are displayed:

    -   Requests per 5 minutes
    -   Average response time
    -   CPU utilization %
    -   Memory utilization %

    ![Request per 5 minutes metric](../images/t-hhd-model-metrics.png)

4.  To generate more requests, or if none appear within this time period, send a few more messages from the Playground, as described in [Chat with your model in the playground](t-hhd-chatting-in-the-playground.md).


## Next steps

[MLflow tracing](t-hhd-tracing-with-mlflow.md)
