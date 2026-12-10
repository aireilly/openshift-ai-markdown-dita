---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Grant access to a project {#granting-access-to-a-project}

To enable your organization to work collaboratively, you can grant access to your project to other users and groups.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  From the list of projects, click the name of the project that you want to grant access to.

    A project details page opens.

3.  Click the **Permissions** tab.

    The **Permissions** page for the project opens.

4.  Click **Manage Permissions**.

5.  From the **Subject Kind** list, select **User** or **Group**.

6.  In the search field, enter the name of the user or group to whom you want to grant access. If the subject is not present in the list, enter the name directly.

7.  From the role selection list, select one of the following access permission levels:

    -   **Admin**: Subjects with this access level can edit project details and manage access to the project.
    -   **Contributor**: Subjects with this access level can view and edit project components, such as its workbenches, connections, and storage.
8.  Review the assignment summary in the confirmation dialog.

9.  Click **Confirm** to apply the access permissions.

10. Optional: To grant access to additional users or groups, repeat this process.


## Verification

-   Users to whom you provided access to the project can perform only the actions permitted by their access permission level.
-   The **Permissions** tab shows the users and groups that you granted access to and their assigned roles.
