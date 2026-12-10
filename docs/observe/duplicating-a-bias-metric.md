---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Duplicate a bias metric {#duplicating-a-bias-metric}

If you want to edit an existing metric, you can duplicate \(copy\) it in the OpenShift AI interface and then edit the values in the copy. However, note that the history of the original metric is not applied to the copy.

## Prerequisites

-   You are familiar with [the bias metrics that you can use with OpenShift AI](using-bias-metrics.md) and how to interpret them.
-   You are familiar with the specific data set schema and understand the names and meanings of the inputs and outputs.
-   There is an existing bias metric that you want to duplicate.

## Procedure

1.  In the left menu of the OpenShift AI dashboard, click **AI hub** → **Deployments**.

2.  On the **Deployments** page, click the name of the model with the bias metric that you want to duplicate.

3.  On the metrics page for the model, click the **Model bias** tab.

4.  Click **Configure**.

5.  On the **Bias metric configuration** page, click the action menu \(⋮\) next to the metric that you want to copy and then click **Duplicate**.

6.  In the **Configure bias metric** dialog, follow these steps:

    1.  In the **Metric name** field, type a unique name for your bias metric. Note that you cannot change the name of this metric later.

    2.  Change the values of the fields as needed. For a description of these fields, see [Creating a bias metric by using the dashboard](creating-a-bias-metric-using-dashboard.md).

7.  Ensure that the values you entered are correct, and then click **Configure**.


## Verification

-   The **Bias metric configuration** page shows the bias metrics that you configured for your model.

## Next steps

To view metrics, on the **Bias metric configuration** page, click **View metrics** in the upper-right corner.
