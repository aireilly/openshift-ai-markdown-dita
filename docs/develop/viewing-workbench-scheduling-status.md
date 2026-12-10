---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View workbench scheduling status {#viewing-workbench-scheduling-status}

You can view the Kueue scheduling status of your workbenches on the workbenches overview page. The scheduling status helps you determine whether a workbench is waiting for resources, has been admitted to a queue, or requires attention.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have a workbench in a project where Kueue manages workload scheduling.
-   The project namespace has the `kueue.openshift.io/managed=true` label.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that contains the workbench.

    A project details page opens.

3.  Click the **Workbenches** tab.

4.  In the **Status** column, view the current scheduling state of the workbench.

    The status shows the current Kueue scheduling state with a human-readable message, such as "Waiting for quota in my-queue" or "Paused by higher-priority job".

    If the workbench is in a **Queued** or **Inadmissible** state and you have RBAC access to the Kueue Visibility API, the status text includes your queue position, such as "1st in my-queue", where position 1 means the workbench is next to be admitted.

5.  To view detailed startup progress, click the status label or the workbench name to open the startup progress modal.

6.  In the startup progress modal, expand the tree to view per-container startup steps.

    The Kueue admission sub-step is displayed under **Pod assigned**, showing the current Kueue state.

7.  Optional: Use the **Progress** and **Events log** tabs for additional detail about the startup process. In Kueue-managed projects, a **Resources** tab is also displayed, showing cluster queue and quota consumption information.


## Verification

-   You can identify the current scheduling state from the **Status** column on the **Workbenches** tab.
-   You can view detailed per-container startup progress in the startup progress modal.

## Additional resources

-   [Kueue workbench scheduling states reference](#kueue-workbench-status-reference)
-   [Kueue workload scheduling status for workbenches](#kueue-workbench-scheduling-status)
