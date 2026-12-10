---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an API key for a user {#create-admin-api-key}

In Red Hat OpenShift AI, you can create API keys on behalf of users to provide them with programmatic access to models through Models-as-a-Service subscriptions.

## Prerequisites

-   You have access to the OpenShift AI dashboard with administrator privileges.
-   You have created at least one Models-as-a-Service \(MaaS\) subscription.

## Procedure

1.  In the OpenShift AI dashboard, click **Gen AI studio** → **API keys**.

2.  Click **Create API key**.

3.  In the **Create API key** dialog, configure the following settings:

    1.  In the **Name** field, enter a descriptive name for the API key.

    2.  Optional: In the **Description** field, enter additional details about what the key is for.

    3.  From the **Subscription** dropdown, select the subscription that determines which models the key can access and the applicable token limits.

        The **Models** section displays the models included in the selected subscription and their configured token limits.

    4.  From the **Expiration** dropdown, select when the key expires: 30 days, 60 days, 90 days \(default\), 180 days, 1 year, or **Custom \(days\)**. If you select **Custom \(days\)**, enter a value between 1 and 365.

        !!! note
            As an administrator, you can set a maximum expiration limit in the `MaasTenantConfig` custom resource. If not set, the default maximum is 90 days.

4.  Click **Create**.

    The **API key created** dialog displays the generated key with a prefix of `sk-oai-`.

    !!! important
        The plaintext key is displayed only during creation and cannot be retrieved later. Save the key in a secrets manager before closing the **API key created** dialog. If you lose the key, you must revoke it and create a new one.

5.  Click the copy icon next to the API key field to copy the key, and then provide it to the user through a secure channel.

6.  Click **Close**.


## Verification

-   The new API key appears in the API keys table with an **Active** status.

## Next steps

-   [Make API calls to models](../develop/make-api-calls-to-maas-models.md)
