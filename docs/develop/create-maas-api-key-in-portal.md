---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an API key in the MaaS Portal {#create-maas-api-key-in-portal}

In the MaaS Portal, you can create an API key for the models that your subscriptions provide.

## Prerequisites

-   You are signed in to the MaaS Portal.
-   Your administrator has assigned you to a subscription.

## Procedure

1.  Open **API keys**.

2.  Select the action to create an API key.

3.  Complete the fields shown in the form and submit it.

    If the form asks you to select a subscription, select one that provides access to the model that your application will use.

    When API key federation is configured, a key created in the MaaS Portal can be used with models served by connected sites.

4.  Copy the key when the MaaS Portal displays it and store it in a secure location that your application can access.

    !!! important
        The plaintext key is displayed only during creation and cannot be retrieved later. If you lose the key, you must revoke it and create a new one.


## Verification

-   The generated API key displays with the `sk-oai-` prefix.
-   You have securely stored the API key for use in API calls.

## Next steps

To verify that the key works and to start sending inference requests, see [Make API calls to models](make-api-calls-to-maas-models.md).
