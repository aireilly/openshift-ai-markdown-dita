---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a custom role from a built-in template {#creating-a-custom-role-from-template}

You can create a custom role by selecting a built-in role template, which pre-populates the role creation form with tested permission rules for common workbench access patterns. Templates reduce the effort of configuring API groups, resources, and verbs individually, while still allowing you to customize the pre-populated values before submitting.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   The `roleManagement` feature flag is enabled in the `OdhDashboardConfig` custom resource. For more information, see [enable-role-management-in-dashboard.md\#](enable-role-management-in-dashboard.md).
-   You have project administrator privileges or you are the project owner.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project in which you want to create a custom role.

    A project details page opens.

3.  Click the **Roles** tab, then click **Create Custom Role**.

    The role creation form opens.

4.  Select a built-in template by using one of the following methods:

    -   Click **Import role template** in the page header. This method replaces all form fields, including the role name, description, labels, and permission rules, with the template values.
    -   Click **Import rules from template** in the **Permission rules** toolbar. This method appends the template’s permission rules to the existing form without overwriting the role name, description, or labels.
    The template catalog modal opens.

    !!! note
        If you use **Import role template** and the form already contains changes, a **Replace current content?** confirmation prompt appears.

5.  Browse or search the template catalog. Templates are organized by category. The following templates are available in the **Workbench management templates** category:

    -   **Workbench maintainer**: Grants full create, read, update, and delete access to workbenches and their supporting resources such as persistent volume claims, secrets, and config maps.
    -   **Workbench reader**: Grants read-only access to workbenches and their supporting resources.
    -   **Workbench updater**: Grants update and patch access to workbenches and full create, read, update, and delete access to supporting resources, but does not grant permission to create or delete workbenches.
6.  Click the template name to select it.

    The form is populated with the template values.

7.  Optional: Customize the pre-populated role name, description, labels, or permission rules as needed.

8.  Optional: Click **YAML** in the page header to preview the resulting Kubernetes `Role` manifest.

9.  Click **Create**.


## Verification

-   The new role is displayed in the **Roles** tab with an **AI role** badge in the **Type** column.

## Troubleshooting {.section .tasktroubleshooting}

If role creation fails with a `forbidden: attempt to grant extra privileges` error, the Kubernetes API server has blocked the request because you are trying to grant permissions that you do not hold yourself. To resolve this issue, verify that you hold all the permissions that you are trying to grant in the role, or contact a cluster administrator to grant you the necessary permissions first.

<related-links>
&#10;    <link href="role-template-permissions-reference.md" format="markdown"/>&#10;    <link href="creating-a-custom-role-in-dashboard.md" format="markdown"/>&#10;  
</related-links>
