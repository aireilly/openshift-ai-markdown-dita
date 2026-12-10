---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Remove access to a project {#removing-access-to-a-project}

You can restrict access to your project by unassigning roles from users and groups. Each role assignment is listed as a separate row on the **Permissions** tab, and you can unassign roles individually.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have OpenShift AI administrator privileges or you are the project owner.
-   You have created a project.
-   You have previously assigned roles to users or groups in your project.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that you want to change the access permissions of.

    A project details page opens.

3.  Click the **Permissions** tab.

    The **Permissions** page for the project opens. Each row shows an individual role assignment for a user or group.

4.  Locate the role assignment that you want to remove and click the action menu \(**⋮**\).

5.  Click **Unassign**.

    The **Unassign role?** dialog opens and warns that the user or group will lose the permissions that this role grants.

    !!! note
        If the role was assigned through OpenShift rather than through the OpenShift AI dashboard, the dialog warns that you cannot reassign the role from OpenShift AI. To reassign this role, you must use the OpenShift web console or CLI.

6.  Click **Unassign role** to confirm.


## Verification

-   The role assignment no longer appears on the **Permissions** tab.
-   The affected user or group can no longer perform the actions that the removed role permitted.
