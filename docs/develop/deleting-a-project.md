---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deleting a project {#deleting-a-project}

You can delete projects so that they do not appear on the OpenShift AI **Projects** page when you no longer want to use them.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the action menu \(**⋮**\) beside the project that you want to delete and then click **Delete project**.

    The **Delete project** dialog opens.

3.  Enter the project name in the text field to confirm that you intend to delete it.

4.  Click **Delete project**.


## Verification

-   The project that you deleted is no longer displayed on the **Projects** page.
-   Deleting a project deletes any associated workbenches, AI pipelines, cluster storage, and connections. This data is permanently deleted and is not recoverable.
