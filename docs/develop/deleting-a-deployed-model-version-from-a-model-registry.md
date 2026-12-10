---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a deployed model version from a model registry {#deleting-a-deployed-model-version-from-a-model-registry}

You can delete the deployments of model versions from a model registry.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least 1 registered model with a deployed model version.
-   You have access to the model registry that contains the model version deployment that you want to delete.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that contains the deployment that you want to delete.

3.  Click the name of a model to view more details.

    The details page for the model opens.

4.  Click the name of the model version with the deployment that you want to delete.

    The details page for the model version opens.

5.  Click **Deployments**.

6.  To delete a deployment, click the action menu \(**⋮**\) beside the deployment, and then click **Delete**.

    The **Delete deployed model?** dialog opens.

7.  Enter the name of the model deployment in the text field to confirm that you intend to delete it.

8.  Click **Delete deployed model**.


## Verification

-   The model deployment is no longer displayed on the **Deployments** tab for the model version.
