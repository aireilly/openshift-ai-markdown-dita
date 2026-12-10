---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a model transfer job {#deleting-model-transfer-job}

You can delete a model transfer job to remove the Kubernetes Job and its owned resources from your namespace. Deleting a transfer job does not affect the storage location of the model if the transfer was successful.

## Prerequisites

-   You have logged in to the Red Hat OpenShift AI dashboard.
-   You have access to a model registry instance.
-   You have at least one model transfer job that you want to delete.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry instance in which to delete a transfer job.

3.  On the **Models** page, click the action menu \(⋮\) beside the **Register model** button, and click **View model transfer jobs**. Alternatively, you can also follow a link in a notification message.

4.  Locate the job to delete in the table, and from the row action menu \(⋮\), click **Delete**.

5.  In the **Delete model transfer job** dialog, enter the job name to confirm deletion.

6.  Click **Delete**.

    This deletes the transfer job and its owned resources of ConfigMap and Secrets.


## Verification

-   The job is removed from the **Model transfer jobs** table.
-   The Kubernetes Job and its owned resources are deleted from the namespace.
-   If the model was successfully transferred before deletion, the model remains available in the OCI registry and the model registry.
