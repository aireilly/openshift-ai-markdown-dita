---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Discover models in the dashboard {#discover-maas-models-in-dashboard}

In Red Hat OpenShift AI, models published to Models-as-a-Service \(MaaS\) are available through the **AI asset endpoints** page in the OpenShift AI dashboard.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   Your administrator has granted your account access to a model.

## Procedure

1.  To view available models, click **Gen AI studio** → **AI asset endpoints**.

    The **Models** tab displays a table with all available model deployments. Each row shows:

    Model
    :   The model deployment name and model ID.

    Use case
    :   The model type, such as LLM for large language models.

    Status
    :   The current operational state of the model: `Ready`, `Not ready`, or `Unknown`.

    Endpoints
    :   A **View** button that opens the endpoint details.

    Playground
    :   An **Add to playground** link for testing the model interactively.

2.  To identify whether a model is published to MaaS, click the **View** button under Endpoints.

    Models published to MaaS display a **Model as a Service** badge at the top of the **Endpoints** dialog. The dialog shows:

    -   The API endpoint URL for accessing the model through the MaaS gateway from outside the cluster
    -   A subscription selector for choosing which subscription to use
    -   A **Generate API key** button for creating 1-hour temporary API keys
    -   A link to the **API keys** page for managing API keys
3.  Copy the external API endpoint URL and note the model ID for use in your application.


## Verification

You have the endpoint URL and model identifier for the model that you want to use.

## Additional resources

-   [Create an API key](create-user-api-key.md)
-   [View your subscriptions and limits](viewing-your-maas-subscriptions.md)
