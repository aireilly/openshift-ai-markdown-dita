---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit or duplicate a custom role {#editing-and-duplicating-custom-roles}

You can edit a custom role to change its permissions, or duplicate it to create a new role based on an existing one. Both actions are available from the **Roles** tab in the OpenShift AI dashboard for namespace-scoped `Role` objects.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   The `roleManagement` feature flag is enabled in the `OdhDashboardConfig` custom resource. For more information, see [enable-role-management-in-dashboard.md\#](enable-role-management-in-dashboard.md).
-   You have project administrator privileges or you are the project owner.
-   At least one custom role exists in the project.

## Procedure

-   To edit a custom role:

    1.  From the OpenShift AI dashboard, click **Projects**.
    2.  Click the name of the project that contains the role you want to edit.
    3.  Click the **Roles** tab.
    4.  Locate the role you want to edit and click the options menu \(⋮\) at the end of the role row.
    5.  Click **Edit**.

        The role editing form opens with the existing role values pre-populated.

    6.  Modify the role name, description, labels, or permission rules as needed.
    7.  Click **Save**.

        The dashboard updates the role in place.

-   To duplicate a custom role:

    1.  From the OpenShift AI dashboard, click **Projects**.
    2.  Click the name of the project that contains the role you want to duplicate.
    3.  Click the **Roles** tab.
    4.  Locate the role you want to duplicate and click the options menu \(⋮\) at the end of the role row.
    5.  Click **Duplicate**.

        The role creation form opens with the duplicated role values pre-populated. The role name is set to "Copy of &lt;original-role-name&gt;", for example, "Copy of my-role".

    6.  Optional: Change the name of the duplicated role.
    7.  Optional: Modify the description, labels, or permission rules as needed.
    8.  Click **Create**.
    !!! note
        The **Edit** and **Duplicate** actions are available only for namespace-scoped `Role` objects. These actions are disabled for `ClusterRole` objects. To edit a `ClusterRole`, use the `oc` CLI or the OpenShift web console.


## Verification

-   The edited or duplicated role is displayed in the **Roles** tab with updated values.
