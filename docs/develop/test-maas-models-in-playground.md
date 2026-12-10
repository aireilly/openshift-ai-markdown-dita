---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Test models in the playground {#test-maas-models-in-playground}

In Red Hat OpenShift AI, the **Gen AI Studio playground** provides a chat-style interface for sending prompts to deployed models and reviewing the responses. You can test Models-as-a-Service \(MaaS\) endpoints in the playground using your existing subscriptions and token quotas.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   You are a member of at least one group that is granted access to a Models-as-a-Service \(MaaS\) subscription.
-   At least one model has been published to MaaS and is included in your subscription.
-   You have deployed an OGX server in your project. For more information, see [Deploying a OGX Server](deploying-ogx-server.md).

## About this task

!!! note
    Playground testing does not require an API key. Instead, it draws directly from your subscription's token quota, applying the same limits that govern programmatic API access. Because playground usage consumes the same token budget as production workloads, heavy testing can deplete your quota and block subsequent API requests. If available, use a subscription dedicated to development and testing.

    For information about API key requirements for programmatic access, see [Manage your API keys](manage-your-maas-api-keys.md).

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **AI asset endpoints**.

2.  Locate the MaaS model that you want to test.

3.  In the **Actions** column for that model, click the action menu \(⋮\) and then select **Try in playground**.

    The playground interface opens in a new browser tab.

4.  In the **Configure** panel, verify your MaaS settings:

    1.  From the **Model** dropdown, verify that the correct model is selected.

        MaaS models are displayed in the format `<endpoint-name>/<model-id>`. For example, `maas-vllm-inference-1/facebook/opt-125m`.

    2.  From the **Subscription** dropdown, select the subscription to use for testing.

        If you belong to multiple subscriptions, select the subscription you want to use for testing.

5.  Test the model by entering a prompt in the message field and then clicking **Send**.

    The model response appears in the chat interface.

6.  Optional: Adjust model parameters, configure system prompts, or use additional playground features.

    For information about playground features such as temperature settings, streaming responses, system prompts, model comparison, RAG integration, and code export, see [Experimenting with models in the gen AI playground](rhoai-3-use-the-gen-ai-playground.md).


## Verification

-   The model returns a response to your prompt.

## Additional resources

-   [Experimenting with models in the gen AI playground](rhoai-3-use-the-gen-ai-playground.md)
-   [View your subscriptions and limits](viewing-your-maas-subscriptions.md)
