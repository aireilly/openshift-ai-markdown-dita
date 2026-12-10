---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View OpenShift AI users {#viewing-data-science-users}

If you have defined OpenShift AI user groups, you can view the users that belong to these groups.

## Prerequisites

-   The Red Hat OpenShift AI user group, administrator group, or both exist.
-   You have the `cluster-admin` role in OpenShift.
-   You have configured a supported identity provider for OpenShift.

## Procedure

1.  In the OpenShift web console, click **User Management** → **Groups**.

2.  Click the name of the group containing the users that you want to view.

    -   For administrative users, click the name of your administrator group. for example, `rhods-admins`.
    -   For normal users, click the name of your user group, for example, `rhods-users`.

        The **Group details** page for the group is displayed.


## Verification

-   In the **Users** section for the relevant group, you can view the users who have permission to access Red Hat OpenShift AI.
