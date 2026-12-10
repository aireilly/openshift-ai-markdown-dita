---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update access to a project {#updating-access-to-a-project}

To change the level of collaboration on your project, you can update the access permissions of users and groups who have access to your project. You can manage permissions from the action menu on individual role assignments or by using the **Manage Permissions** flow.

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

4.  Locate the role assignment that you want to update and click the action menu \(**⋮**\).

5.  Click **Manage permissions**.

    The **Manage Permissions** dialog opens.

6.  From the role selection list, select the updated access permission level or custom role for the subject.

7.  Review the updated assignment summary in the confirmation dialog.

8.  Click **Confirm** to apply the updated access permissions.


## Verification

-   The **Permissions** tab shows the updated roles assigned to the users and groups whose access permissions you changed.
