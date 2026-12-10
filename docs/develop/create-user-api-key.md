---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an API key {#create-user-api-key}

In Red Hat OpenShift AI, you can create Models-as-a-Service \(MaaS\) API keys to authenticate inference requests to large language models. Create a permanent key or a temporary 1-hour key in the OpenShift AI dashboard, or create a key in the MaaS Portal. Use the procedure for the interface that you use.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard or the MaaS Portal.
-   Your administrator has deployed Models-as-a-Service and assigned you to a subscription.
-   You are a member of at least one OpenShift group that is included in a MaaS subscription.

## About this task

!!! note
    If you authenticate to OpenShift AI using an external OIDC provider, create API keys through the MaaS API using `curl` or another HTTP client, not through the dashboard.

!!! important
    Your group membership is captured at API key creation time. If your group membership changes after the key is created, the key retains the original group associations. To reflect updated group membership, revoke the existing key and create a new one.

## Verification

-   The generated API key displays with the `sk-oai-` prefix.
-   You have securely stored the API key for use in API calls.

## Next steps

To verify that the key works and to start sending inference requests, see [Make API calls to models](make-api-calls-to-maas-models.md).
