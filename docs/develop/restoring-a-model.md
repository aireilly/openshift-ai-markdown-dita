---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Restore a model {#restoring-a-model}

You can restore an archived model. The model and all of its versions will be restored and returned to the registered models list.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least one archived model.
-   You have access to the model registry that contains the model that you want to restore.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that you want to restore a model in.

3.  Click the action menu \(**⋮**\) beside the **Register model** button, and then click **View archived models**.

    The archived models page for the model registry opens.

4.  Click the action menu \(**⋮**\) beside the model that you want to restore.

5.  Click **Restore model**.

6.  In the **Restore model?** dialog that is displayed, click **Restore**.


## Verification

-   The model is displayed on the **Model registry** page.
-   The model is no longer displayed on the archived models page for the model registry.
