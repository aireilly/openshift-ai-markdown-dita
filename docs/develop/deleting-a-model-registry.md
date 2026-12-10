---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a model registry {#deleting-a-model-registry}

You can delete model registries that you no longer require.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   An available model registry exists in your deployment.

## About this task

!!! important
    When you delete a model registry, databases connected to the model registry will not be removed. To remove any remaining databases, contact your cluster administrator.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Model resources and operations** → **AI registry settings**.

2.  Click the action menu \(**⋮**\) beside the model registry that you want to delete.

3.  Click **Delete model registry**.

4.  In the **Delete model registry?** dialog that opens, enter the name of the model registry in the text field to confirm that you intend to delete it.

5.  Click **Delete model registry**.


## Verification

-   The model registry is no longer displayed on the **AI registry settings** page.
