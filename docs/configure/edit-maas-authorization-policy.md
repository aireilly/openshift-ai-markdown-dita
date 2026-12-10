---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit an authorization policy {#edit-maas-authorization-policy}

In Red Hat OpenShift AI, you can use the dashboard to edit Models-as-a-Service \(MaaS\) authorization policies to add or remove authorized groups and model endpoints.

## Prerequisites

-   You have access to the OpenShift AI dashboard with administrator privileges.
-   At least one authorization policy exists.

!!! important
    Editing an authorization policy takes effect when you save your changes:

    -   Adding groups grants API gateway access to users in those groups.
    -   Removing groups revokes API gateway access for users in those groups, including users with active sessions.
    -   Users and applications might experience access changes or receive 403 Forbidden errors based on the new configuration.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance** and click the **Authorization policies** tab.

2.  In the row for the authorization policy you want to edit, click the action menu \(⋮\), and then select **Edit**.

3.  In the **Edit authorization policy** dialog, modify the following settings as needed:

    1.  Update the **Name** field to change the policy display name.

    2.  Update the **Description** field to change the policy description.

    3.  From the **Groups** dropdown, add or remove groups:

        <div>

        -   To add groups, select additional groups from the dropdown or type to add a new group name.
        -   To remove a group, click the remove icon \(×\) next to the group name.

            !!! note
                The available groups depend on your authentication configuration: OpenShift groups when using OpenShift authentication, or OIDC group claims when using external OIDC.

        </div>

    4.  In the **Models** section, add or remove models:

        <div>

        -   To add models, click **Add models** to open the **Add models to authorization policy** dialog. Select the models to add, and then click **Add models** in the dialog to confirm.
        -   To remove a model, click the action menu \(⋮\) for the model, and then select **Remove**.

        </div>
4.  Click **Save** to apply your changes.


## Verification

-   The updated authorization policy appears in the Authorization policies table. To confirm specific changes, click the policy name to open the detail view.
-   Confirm the updated configuration on the `MaaSAuthPolicy` resource:

    ```terminal
    $ oc get maasauthpolicy <policy-name> -n models-as-a-service -o yaml
    ```
