---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Archive a model version {#archiving-a-model-version}

You can archive a model version that you no longer require. The model version will be archived and unavailable for use unless it is restored.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least 1 registered model.
-   You have access to the model registry that contains the model version that you want to archive.

## About this task

!!! important
    Deployed model versions cannot be archived. To archive a model version, you must first delete all deployments of the version from the **AI hub** → **Models** → **Deployments** page.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that you want to archive a model in.

3.  In the **Model name** column, click the name of the model that contains the version that you want to archive.

    The details page for the model version opens.

4.  Click the action menu \(**⋮**\) beside the version that you want to archive.

5.  Click **Archive model version**.

6.  In the **Archive version?** dialog that opens, enter the name of the model version in the text field to confirm that you intend to archive it.

7.  Click **Archive**.


## Verification

-   The model version is no longer visible on the details page for the model.
-   The model version is displayed on the archived versions page for the model.
