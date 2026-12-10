---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure routing to an external model provider {#configure-external-model-provider}

Configure the Red Hat OpenShift AI inference gateway to route inference requests to an external AI model provider such as Amazon Bedrock, Azure OpenAI, or Google Vertex AI.

## Prerequisites

-   You have cluster administrator access to an OpenShift Container Platform cluster.
-   Red Hat OpenShift AI is installed and the Models as a Service \(MaaS\) feature is enabled.
-   You have obtained an API key from the external provider \(Amazon Bedrock, Azure OpenAI, or Google Vertex AI\).
-   The `oc` command-line tool is installed.
-   You are logged in to the OpenShift cluster as a user with cluster-admin privileges.

## About this task

Use this procedure to configure the inference gateway to route requests to an external model provider. This enables you to access frontier models hosted by external providers while maintaining unified authentication, rate limiting, and metering through Red Hat OpenShift AI.

## Procedure

1.  Create a namespace for the external model if it does not already exist.

    ```
    oc create namespace llm
    oc label namespace llm istio-injection=enabled
    ```

    Replace *llm* with your preferred namespace name for model deployments.

2.  Create a secret containing the provider API key.

    ```
    oc create secret generic provider-api-key -n llm \
      --from-literal=api-key='YOUR_API_KEY'
    
    oc label secret provider-api-key -n llm \
      inference.llm-d.ai/ipp-managed=true
    ```

    Replace *provider-api-key* with a descriptive name for the secret, and *YOUR\_API\_KEY* with the actual API key from your provider.

    !!! important
        The secret must include the label `inference.llm-d.ai/ipp-managed=true` to allow the Inference Payload Processor to access it for credential injection.

3.  Register the external model using the Red Hat OpenShift AI dashboard.

    1.  Navigate to the Red Hat OpenShift AI dashboard.

    2.  In the left navigation menu, click **AI hub**, then click **Models**.

    3.  Click the **Deployments** tab, then select the **External models** tab.

    4.  Click **Add external model**.

    5.  In the **Project** field, select the namespace you created in step 1.

    6.  In the **Name** field, enter a unique name for the model \(for example, `gpt-4o`\).

        Optional: Click **Edit resource name** to customize the Kubernetes resource name separately from the display name.

    7.  Optional: In the **Description** field, enter a description for the model.

    8.  In the **Provider references** section, click **Add provider reference**.

    9.  On the **Provider** page, select **Create new provider**.

        !!! note
            If you have already created a provider, you can select **Use existing provider** and skip to step 3.m.

    10. In the **Name** field, enter a name for the provider \(for example, `openai-provider`\).

    11. Optional: In the **Description** field, enter a description for the provider.

    12. In the **Provider type** dropdown, select the external provider type.

        Supported values: `OpenAI`, `Anthropic`, `Azure OpenAI`, `AWS Bedrock`, or `Google Vertex AI`.

    13. In the **Endpoint** field, enter the fully qualified domain name of the provider API \(for example, `api.openai.com`\).

        Do not include `https://` or a path to a specific model. The endpoint must be an FQDN with no scheme or path \(for example, `api.openai.com`\).

    14. In the **Secret** dropdown, select **Create new secret**.

        !!! note
            If you created the secret in step 2, you can select it from the dropdown and skip to step 3.r.

    15. In the **Secret name** field, enter a name for the secret \(for example, `openai-api-key`\).

    16. In the **API key** field, paste your provider API key.

    17. In the **Authentication type** dropdown, select the authentication method.

        <div>

        -   **API key**: Authenticates requests with a bearer token in the Authorization header. Most common for OpenAI and Anthropic providers.
        -   **Signature Version 4**: An AWS request signing protocol that uses access key credentials. Used with AWS Bedrock.
        -   **OAuth 2.0**: Authenticates using a client credentials flow. A service account credential is exchanged for a short-lived access token. Used with Google Vertex AI.

        </div>
    18. Optional: Expand **Advanced settings** to define provider-level key-value pairs.

        These pairs are inherited by all models that reference this provider. If a model's request path contains a placeholder such as `[project]`, the system replaces it with the matching value defined here.

    19. Click **Next**.

    20. On the **Model configuration** page, in the **API format** dropdown, select the API format.

        <div>

        -   **OpenAI Chat**: OpenAI Chat Completions API format. Use for OpenAI, Azure OpenAI, AWS Bedrock, and Google Vertex AI providers.
        -   **Anthropic Messages**: Anthropic Messages API format. Use for Anthropic providers or Vertex AI with Anthropic models.

        </div>
    21. In the **Model ID** field, enter the exact model identifier that the provider's API expects \(for example, `gpt-4o` for OpenAI or `claude-sonnet-4-5-20241022` for Anthropic\).

        This exact model ID must match the provider's documentation. For example, use `gpt-4o` or `claude-sonnet-4-5-20241022`. For Google Vertex AI, use the `publisher/model` format \(for example, `google/gemini-2.5-flash`\).

    22. In the **Path** field, enter the URL path appended to the provider endpoint when routing requests.

        Placeholders such as `[project]` or `[location]` are replaced with values from the provider's key-value pairs or model-level key-value pairs. This field is prefilled with the default path for the selected API format.

        Examples:

        <div>

        -   OpenAI: `/v1/chat/completions`
        -   Anthropic: `/v1/messages`
        -   Azure OpenAI: `/openai/deployments/[deployment]/chat/completions?api-version=[api-version]`

        </div>
    23. Optional: Expand **Advanced settings** to view provider-level key-value pairs and add model-level overrides.

        **Provider key-value pairs**: These pairs are inherited from the provider and are displayed as read-only. If the request path contains a placeholder such as `[project]`, the system replaces it with the matching value defined here.

        **Model key-value pairs**: Add key-value pairs for this provider reference only. Values replace matching placeholders in the request path. If a key matches one inherited from the provider, the value here is used instead.

    24. Click **Create** to create the provider reference.

        You return to the Add external model form. The provider reference appears in the Provider references section.

    25. Optional: In the **Endpoint availability** section, select **GenAI studio for subscribed users** to make the model available on the AI asset endpoints page and Playground.

        !!! important
            Enabling this option does not grant access by itself. An administrator must configure subscriptions and authorization policies under **Settings** → **MaaS governance**. To view their API keys, subscriptions, and accessible models, users can go to **Gen AI studio** → **API keys**.

    26. Click **Create**.


    The Red Hat OpenShift AI dashboard creates an `ExternalProvider` and `ExternalModel` custom resource, along with the necessary service mesh routing rules and an HTTP route. The external model appears in the External models table.

4.  Configure authentication and rate limiting policies for the external model. Create a `MaaSAuthPolicy` to control which users or groups can access the model, and a `MaaSSubscription` to define token rate limits.

    ```
    cat <<EOF | oc apply -f -
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSAuthPolicy
    metadata:
      name: model-name-access
      namespace: models-as-a-service
    spec:
      modelRefs:
      - name: model-name
        namespace: llm
      subjects:
        groups:
        - name: "system:authenticated"
    ---
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSSubscription
    metadata:
      name: model-name-subscription
      namespace: models-as-a-service
    spec:
      owner:
        groups:
        - name: "system:authenticated"
      modelRefs:
      - name: model-name
        namespace: llm
        tokenRateLimits:
        - limit: 100000
          window: "1h"
    EOF
    ```

    Replace *model-name* with the name of your external model, and *llm* with your model namespace. Adjust the rate limits as needed for your use case.


## Verification

The external model is registered and accessible through the Red Hat OpenShift AI inference gateway. Users can send inference requests to the model using the gateway endpoint and receive responses from the external provider.

## Next steps

-   Verify the external model connection by sending a test inference request.
-   Monitor external model usage and costs through the Red Hat OpenShift AI dashboard.
-   Update the provider API key in the Kubernetes secret if it expires or needs to be rotated.

## Additional resources

-   [Verify external model connection](verify-external-model-connection.md)
-   [Supported external model providers](supported-external-model-providers.md)
-   [Update an external model registration](edit-external-provider-or-model.md)
