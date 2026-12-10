---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add users to OpenShift AI user groups {#adding-users-to-user-groups}

By default, all OpenShift users have access to Red Hat OpenShift AI.

## Prerequisites

-   You have configured a supported identity provider for OpenShift.
-   You are assigned the `cluster-admin` role in OpenShift.
-   You have defined an administrator group and user group for OpenShift AI.

## About this task

Optionally, you can restrict user access to your OpenShift AI instance by defining user groups. You must grant users permission to access Red Hat OpenShift AI by adding user accounts to the Red Hat OpenShift AI user group, administrator group, or both. You can either use the default group name, or specify a group name that already exists in your identity provider.

The **user group** provides the user with access to product components in the Red Hat OpenShift AI dashboard, such as AI pipelines, and associated services, such as Jupyter. By default, users in the **user group** have access to AI pipeline applications within projects that they created.

The **administrator group** provides the user with access to developer and administrator functions in the Red Hat OpenShift AI dashboard, such as AI pipelines, and associated services, such as Jupyter. Users in the **administrator group** can configure AI pipeline applications in the OpenShift AI dashboard for any project.

If you restrict access by using user groups, users that are not in the OpenShift AI user group or administrator group cannot view the dashboard and use associated services, such as Jupyter. They are also unable to access the **Cluster settings** page.

!!! important
    If you are using LDAP as your identity provider, you need to configure LDAP syncing to OpenShift. For more information, see [Syncing LDAP groups](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/ldap-syncing).

Follow the steps in this section to add users to your OpenShift AI administrator and user groups.

Note: You can add users in OpenShift AI but you must manage the user lists in the OpenShift web console.

## Procedure

1.  In the OpenShift web console, click **User Management** → **Groups**.

2.  Click the name of the group you want to add users to.

    -   For administrative users, click the administrator group, for example, `rhods-admins`.
    -   For normal users, click the user group, for example, `rhods-users`.

        The **Group details** page for that group opens.

3.  Click **Actions** → **Add Users**.

    The **Add Users** dialog opens.

4.  In the **Users** field, enter the relevant user name to add to the group.

5.  Click **Save**.


## Verification

-   Click the **Details** tab for each group and confirm that the **Users** section contains the user names that you added.
