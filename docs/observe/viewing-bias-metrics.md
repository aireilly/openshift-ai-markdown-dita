---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View bias metrics for a model {#viewing-bias-metrics}

After you create bias monitoring metrics, you can use the OpenShift AI dashboard to view and update the metrics that you configured.

## Prerequisites

-   You configured bias metrics for your model as described in [Creating a bias metric](creating-a-bias-metric.md).

## Procedure

1.  In the OpenShift AI dashboard, click **AI hub** → **Deployments**.

2.  On the **Deployments** page, click the name of a model that you want to view bias metrics for.

3.  On the metrics page for the model, click the **Model bias** tab.

4.  To update the metrics shown on the page, follow these steps:

    1.  In the **Metrics to display** section, use the **Select a metric** list to select a metric to show on the page.

        !!! note
            Each time you select a metric to show on the page, an additional **Select a metric** list is displayed. This enables you to show multiple metrics on the page.

    2.  From the **Time range** list in the upper-right corner, select a value.

    3.  From the **Refresh interval** list in the upper-right corner, select a value.

        The metrics page shows the metrics that you selected.

5.  Optional: To remove one or more metrics from the page, in the **Metrics to display** section, perform one of the following actions:

    -   To remove an individual metric, click the cancel icon \(✖\) next to the metric name.
    -   To remove all metrics, click the cancel icon \(✖\) in the **Select a metric** list.
6.  Optional: To return to configuring bias metrics for the model, on the metrics page, click **Configure** in the upper-right corner.


## Verification

-   The metrics page shows the metrics selections that you made.
