---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a custom role in the dashboard {#creating-a-custom-role-in-dashboard}

You can create a custom RBAC role for a Data Science Project directly from the OpenShift AI dashboard by using a form-based interface. The form guides you through selecting API groups, resource types, and verbs without requiring you to write YAML manually.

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

4.  In the **Role configuration** section, configure the role metadata:

    1.  In the **Role name** field, enter a display name for the role. The dashboard automatically generates a valid Kubernetes resource name from the display name.

    2.  Optional: In the **Description** field, enter a description of the role’s purpose.

    3.  Optional: In the **Labels** section, add key-value labels to the role. Click **Add label** and enter a key and value. Labels must follow [Kubernetes label conventions](https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#syntax-and-character-set). Duplicate keys are not allowed.

5.  In the **Permission rules** section, add one or more permission rules:

    1.  Click **Add Rule**.

        The **Add Rule** modal opens.

    2.  Select an API group from the **API group** list.

    3.  Select one or more resource types from the **Resource types** list.

    4.  Select one or more verbs from the **Verbs** list to define the actions that the role permits on the selected resources.

    5.  Click **Add** to add the rule to the role.

    6.  Repeat these substeps to add additional rules as needed.

6.  Optional: Preview the resulting Kubernetes `Role` YAML by clicking **YAML** in the page header. The YAML view is read-only and updates in real time as you modify the form. You can copy the YAML to your clipboard, download it as a file, or switch to a full-screen view. To make changes, switch back to the **Form** view.

7.  Click **Create**.

    The dashboard creates a namespace-scoped Kubernetes `Role` object in the project namespace. The role automatically receives the `opendatahub.io/dashboard: 'true'` label and the `openshift.io/display-name` annotation.


## Verification

-   The new role is displayed in the **Roles** tab with an **AI role** badge in the **Type** column.
-   You can assign the role to users or groups from the **Permissions** tab.

## Troubleshooting {.section .tasktroubleshooting}

If role creation fails with a `forbidden: attempt to grant extra privileges` error, the Kubernetes API server has blocked the request because you are trying to grant permissions that you do not hold yourself. To resolve this issue, verify that you hold all the permissions that you are trying to grant in the role, or contact a cluster administrator to grant you the necessary permissions first.

<related-links>
&#10;    <link href="creating-a-custom-role-from-template.md" format="markdown"/>&#10;    <link href="creating-a-custom-workbench-role.md" format="markdown"/>&#10;    <link href="role-template-permissions-reference.md" format="markdown"/>&#10;  
</related-links>
