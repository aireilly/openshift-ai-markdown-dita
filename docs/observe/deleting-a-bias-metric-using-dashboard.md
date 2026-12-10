---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a bias metric by using the dashboard {#deleting-a-bias-metric-using-dashboard}

You can use the OpenShift AI dashboard to delete a bias metric for a model.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   There is an existing bias metric that you want to delete.

## Procedure

1.  In the left menu of the OpenShift AI dashboard, click **AI hub** → **Deployments**.

2.  On the **Deployments** page, click the name of the model with the bias metric that you want to delete.

3.  On the metrics page for the model, click the **Model bias** tab.

4.  Click **Configure**.

5.  Click the action menu \(⋮\) next to the metric that you want to delete and then click **Delete**.

6.  In the **Delete bias metric** dialog, type the metric name to confirm the deletion.

    !!! note
        You cannot undo deleting a bias metric.

7.  Click **Delete bias metric**.


## Verification

-   The **Bias metric configuration** page does not show the bias metric that you deleted.
