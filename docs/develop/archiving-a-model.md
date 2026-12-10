---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Archive a model {#archiving-a-model}

You can archive a model that you no longer require. The model and all of its versions will be archived and unavailable for use unless it is restored.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least 1 registered model.
-   You have access to the model registry that contains the model that you want to archive.

## About this task

!!! important
    Models with deployed versions cannot be archived. To archive a model, you must first delete all deployments of its registered versions from the **AI hub** → **Models** → **Deployments** page.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that you want to archive a model in.

3.  Click the action menu \(**⋮**\) beside the model that you want to archive.

4.  Click **Archive model**.

5.  In the **Archive model?** dialog that is displayed, enter the name of the model in the text field to confirm that you intend to archive it.

6.  Click **Archive**.


## Verification

-   The model is no longer visible on the **Model registry** page.
-   The model is displayed on the archived models page for the model registry.
