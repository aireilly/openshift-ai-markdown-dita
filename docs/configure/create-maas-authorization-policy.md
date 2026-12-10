---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an authorization policy {#create-maas-authorization-policy}

In Red Hat OpenShift AI, you can create authorization policies to control which groups can access AI model endpoints through the API gateway.

## Prerequisites

-   You have access to the OpenShift AI dashboard with administrator privileges.
-   You have published at least one model to Models-as-a-Service \(MaaS\).

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance** and click the **Authorization policies** tab.

2.  Click **Create authorization policy**.

3.  In the **Create authorization policy** dialog, configure the following settings:

    1.  In the **Name** field, enter a unique name for the authorization policy.

        !!! note
            By default, the resource name matches the policy name. To customize the resource name, click **Edit resource name** and enter a different value. The resource name identifies the underlying `MaaSAuthPolicy` custom resource in OpenShift.

    2.  Optional: In the **Description** field, enter a description explaining the purpose of the policy.

    3.  From the **Groups** dropdown, select the groups to authorize for API gateway access.

        You can select multiple groups or type to add a new group name. Groups can come from OpenShift Group objects, API key group snapshots, or OIDC token claims depending on how users authenticate.

    4.  In the **Models** section, click **Add models**.

    5.  In the **Add models to authorization policy** dialog, browse the list of available models or use the search field to filter by name or description.

    6.  Review the **Subscriptions** and **Policies** columns to see which subscriptions and policies already include each model.

    7.  For each model you want to add, click **Add model**.

    8.  Click **Add models** to add the selected models to the policy.

        The **Models** section displays a table with the selected models and their project namespaces.

4.  Click **Create authorization policy**.

    !!! note
        If you create a subscription with the **Create matching authorization policy** option selected, an authorization policy is created automatically with the same groups and models as the subscription. You only need to create authorization policies manually when you want to configure API gateway access independently of subscriptions.


## Verification

-   The new authorization policy appears in the Authorization policies table with an **Active** phase.

## Next steps

-   [Create an API key for a user](create-admin-api-key.md)
