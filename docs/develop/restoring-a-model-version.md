---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Restore a model version {#restoring-a-model-version}

You can restore an archived model version. The model version will be restored and returned to the versions list for the model.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least one archived model version.
-   You have access to the model registry that contains the model version that you want to restore.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that you want to restore a model version in.

3.  In the **Model name** column, click the name of the model that contains the version that you want to restore.

    The details page for the model version opens.

4.  Click the action menu \(**⋮**\) beside the **Register new version** button, and then click **View archived versions**.

    The archived versions page for the model opens.

5.  Click the action menu \(**⋮**\) beside the version that you want to restore.

6.  Click **Restore version**.

7.  In the **Restore version?** dialog that opens, click **Restore**.

    The details page for the version opens.


## Verification

-   The model version is displayed on the details page for the model.
-   The model is no longer displayed on the archived versions page for the model.
