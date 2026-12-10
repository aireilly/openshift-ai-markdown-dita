---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Revoke user access to basic workbenches {#revoking-user-access-to-basic-workbenches}

You can revoke a user’s access to basic workbenches by removing the user from the OpenShift AI user groups that define access to OpenShift AI. When you remove a user from the user groups, the user is prevented from accessing the OpenShift AI dashboard and from using associated services that consume resources in your cluster.

## Prerequisites

-   You have stopped any workbenches owned by the user you want to delete.
-   You are assigned the `cluster-admin` role in OpenShift.
-   You are using OpenShift AI user groups, and the user is part of the user group, administrator group, or both.

## About this task

!!! important
    Follow these steps only if you have implemented OpenShift AI user groups to restrict access to OpenShift AI. To completely remove a user from OpenShift AI, you must remove them from the allowed group in your OpenShift identity provider.

## Procedure

1.  In the OpenShift web console, click **User Management** → **Groups**.

2.  Click the name of the group that you want to remove the user from.

    -   For administrative users, click the name of your administrator group, for example, `rhods-admins`.
    -   For non-administrator users, click the name of your user group, for example, `rhods-users`.

    The **Group details** page for the group is displayed.

3.  In the **Users** section on the **Details** tab, locate the user that you want to remove.

4.  Click the action menu \(**⋮**\) beside the user that you want to remove and click **Remove user**.


## Verification

-   In the **Users** section on the **Details** tab of the **Group details** page, confirm that the user that you removed is not visible. In **Workloads** → **Pods**, select the default workbench project \(`rhods-notebooks` or your custom workbench namespace\), and ensure that there is no workbench pod for this user. If you see a pod named `jupyter-nb-<username>-*` for the user that you have removed, delete that pod to ensure that the deleted user is not consuming resources on the cluster.
-   In the OpenShift AI dashboard, check the list of projects. Delete any projects that belong to the user.
