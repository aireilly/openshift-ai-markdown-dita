---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Assign custom roles to project users {#assigning-custom-roles-to-project-users}

As a project administrator, you can assign custom roles to users and groups from the **Permissions** tab in the OpenShift AI dashboard. Custom roles provide fine-grained, resource-level permissions for workbenches within a project.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have project administrator privileges or you are the project owner.
-   You have created a project.
-   One or more custom roles with the `opendatahub.io/dashboard: 'true'` label exist in the project namespace. You can create custom roles by using the OpenShift AI dashboard or the `oc` CLI. For more information, see [creating-a-custom-role-in-dashboard.md\#](creating-a-custom-role-in-dashboard.md) or [creating-a-custom-workbench-role.md\#](creating-a-custom-workbench-role.md).

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project in which you want to assign custom roles.

    A project details page opens.

3.  Click the **Permissions** tab.

    The **Permissions** page for the project opens.

4.  Click **Manage Permissions**.

5.  From the **Subject Kind** list, select **User** or **Group**.

6.  In the search field, enter the name of the user or group to whom you want to assign a role. If the subject is not present in the list, enter the name directly.

7.  From the role selection list, select the custom role to assign. The dashboard displays roles that have the `opendatahub.io/dashboard: 'true'` label with an **AI role** label in the **Role type** column, distinguishing them from default OpenShift roles.

    !!! note
        You can select multiple roles simultaneously for a single subject. The effective permissions are the union of all assigned roles.

8.  Review the role assignment summary in the confirmation dialog.

9.  Click **Confirm** to apply the role assignments.


## Verification

-   The **Permissions** tab shows the custom roles assigned to each user and group.
-   Users with assigned custom roles can perform only the actions permitted by their roles.
