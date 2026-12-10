---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View connected workbenches from the Feature Store details page {#viewing-connected-workbenches-from-feature-store}

You can view which workbenches are consuming a Feature Store instance from the Feature Store details page in the OpenShift AI dashboard.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   At least one workbench is connected to the Feature Store instance you want to inspect.

## Procedure

1.  In the OpenShift AI dashboard, click **Data Science Projects**.

2.  Click the name of the project that contains the Feature Store instance you want to inspect.

3.  Navigate to the Feature Store details page by clicking the name of the Feature Store instance.

4.  Locate the **View Connected Workbenches** section below the Feature Store overview.

    The table displays the following columns for each connected workbench:

    -   **Workbench name**: The name of the connected workbench.
    -   **Project**: The project where the workbench is created or that the user is authorized to access.
    -   **Permissions**: The permissions that users have on the project to consume features or push features.
5.  Optional: Use the pagination controls to browse large lists of connected workbenches.

6.  Optional: Filter or search by workbench name, project name, or permissions to find a specific connection.

7.  Optional: Click a workbench name to navigate directly to that workbench’s details page.


## Verification

-   Confirm that the displayed workbenches match the connections you expect. Only workbenches in projects that you are authorized to view appear in the list.
-   To verify that Feature Store connectivity is working within a specific workbench, open the workbench notebook and run your feature retrieval code.
