---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a workbench from a project {#deleting-a-workbench-from-a-project}

You can delete workbenches from your projects to help you remove Jupyter notebooks that are no longer relevant to your work.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project with a workbench.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that you want to delete the workbench from.

    A project details page opens.

3.  Click the **Workbenches** tab.

4.  Click the action menu \(**⋮**\) beside the workbench that you want to delete and then click **Delete workbench**.

    The **Delete workbench** dialog opens.

5.  Enter the name of the workbench in the text field to confirm that you intend to delete it.

6.  Click **Delete workbench**.


## Verification

-   The workbench that you deleted is no longer displayed on the **Workbenches** tab for the project.
-   The custom resource \(CR\) associated with the workbench’s Jupyter notebook is deleted.
