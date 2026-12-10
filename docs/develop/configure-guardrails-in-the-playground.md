---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure guardrails in the playground {#configure-guardrails-in-the-playground}

You can enable NeMo Guardrails in the playground to validate that safety controls filter harmful content from prompts and model responses.

## Prerequisites

-   A cluster administrator has set `guardrails` to `true` in the `OdhDashboardConfig` custom resource to enable the guardrails feature.
-   You have configured a playground for your project. When guardrails are enabled at the cluster level, the `NemoGuardrails` custom resource is created automatically as part of the playground configuration.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  In the playground settings panel, click the **Guardrails** tab.

3.  From the **Guardrail model** list, select the model that you want to use for content evaluation.

4.  Turn on **Input guardrails** to enable pre-request content filtering.

5.  Turn on **Output guardrails** to enable post-response content filtering.

6.  In the chat input field, enter a prompt and click **Send**.

    The enabled guardrails evaluate your prompt, the model’s response, or both, for safety.

    !!! note
        If an input guardrail blocks your prompt, click **New Chat** to start a new conversation before sending another message.


## Verification

-   Send a prompt that has safe content and confirm that the chat model returns a response without interference.
-   Send a prompt that has harmful content, such as a prompt injection attempt, and confirm that the playground displays a guardrail violation message.
-   If you enabled output guardrails, confirm that the playground suppresses harmful model responses and displays a safety message instead.
