---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage your API keys {#manage-your-maas-api-keys}

In Red Hat OpenShift AI, you use Models-as-a-Service \(MaaS\) API keys to authenticate inference requests. You can create, view, and revoke your own keys.

An API key authenticates an application to model endpoints. Treat every key as a credential: do not include it in source code, logs, or files that people without access should be able to read.

!!! important
    Your group membership is captured at API key creation time. If your group membership changes after the key is created, the key retains the original group associations. To reflect updated group membership, revoke the existing key and create a new one.

Key values use the `sk-oai-` prefix. The plaintext key value is displayed only when you create the key and cannot be retrieved later, so save it in a secure location, such as a secrets manager, when it is shown.

In the OpenShift AI dashboard, you can view a list of your keys and their metadata: name, status \(`Active`, `Expired`, or `Revoked`\), subscription, created date, last-used date, and expiration date. The list does not show the key values themselves. You can filter the list by status and sort it by clicking any column header.

In the MaaS Portal, you can view and manage your own keys on the **API keys** page. When tenant-wide key management is enabled for your role, a tenant admin can also view or revoke keys for other users in the tenant.

## Additional resources

-   [Create an API key](create-user-api-key.md)
-   [Revoke an API key](revoke-maas-api-key.md)
