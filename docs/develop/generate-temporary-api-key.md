---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Generate a temporary API key in the dashboard {#generate-temporary-api-key}

In Red Hat OpenShift AI, you can generate a temporary 1-hour API key directly from the **Endpoints** dialog for quick testing and prototyping of Models-as-a-Service \(MaaS\) endpoints.

## Prerequisites

-   You have access to the OpenShift AI dashboard.
-   Your administrator has enabled Models-as-a-Service and assigned you to a subscription.

## Procedure

1.  In the OpenShift AI dashboard, click **Gen AI studio** → **AI asset endpoints**.

2.  On the **Models** tab, locate the model you want to access and click **View** in the **Endpoints** column.

3.  In the **Endpoints** dialog, verify that the model displays a **Model as a Service** badge at the top.

4.  Copy the external API endpoint URL and store it securely. This URL is required for API calls to the model.

5.  Under the **Authentication** section, select your subscription from the **Subscription** dropdown.

6.  Click **Generate API key**.

7.  Copy the generated API key immediately and store it securely.

    !!! important
        The temporary API key is displayed only once and expires after 1 hour. Temporary API keys generated from the **Endpoints** dialog are scoped to the selected subscription. To create API keys with custom expiration dates, use the **Create API key** procedure on the **API keys** page.

8.  Click **Close**.


## Verification

-   The generated API key displays with the `sk-oai-` prefix.
-   You have securely stored both the API key and the external API endpoint URL for use in API calls.

## Next steps

-   [Make API calls to models](make-api-calls-to-maas-models.md)
