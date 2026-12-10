---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete cluster storage from a project {#deleting-cluster-storage-from-a-project}

You can delete cluster storage from your projects to help you free up resources and delete unwanted storage space.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project with cluster storage.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that you want to delete the storage from.

    A project details page opens.

3.  Click the **Cluster storage** tab.

4.  Click the action menu \(**⋮**\) beside the storage that you want to delete and then click **Delete storage**.

    The **Delete storage** dialog opens.

5.  Enter the name of the storage in the text field to confirm that you intend to delete it.

6.  Click **Delete storage**.


## Verification

-   The storage that you deleted is no longer displayed on the **Cluster storage** tab for the project.
-   The persistent volume \(PV\) and persistent volume claim \(PVC\) associated with the cluster storage are both permanently deleted. This data is not recoverable.
