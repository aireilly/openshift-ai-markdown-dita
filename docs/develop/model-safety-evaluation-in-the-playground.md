---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model safety evaluation in the playground {#model-safety-evaluation-in-the-playground}

The playground integrates with NeMo Guardrails to give you real-time safety validation alongside model evaluation. Instead of deploying and testing guardrails separately, you can enable guardrails directly in the playground to validate that safety controls work before you build your application.

!!! important
    Model safety evaluation in the playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

Guardrails use a guardrail model to evaluate the safety of content. This model is distinct from the chat model that generates responses, but is selected from the same models available in your playground configuration. When you enable guardrails, the guardrail model analyzes prompts and responses for harmful content, prompt injection attempts, and sensitive data.

The playground supports two types of guardrails that you can enable independently:

Input guardrails
:   Evaluate user prompts before they reach the chat model. If the guardrail model flags a prompt as harmful, the playground blocks the request and displays a safety message. You must start a new chat to continue after an input violation.

Output guardrails
:   Evaluate model responses after the chat model generates them. If the guardrail model flags a response as harmful, the playground suppresses the response and displays a safety message instead. For streaming responses, output guardrails evaluate content in chunks as the chat model generates it.

You can enable input guardrails, output guardrails, or both at the same time. Input and output guardrails operate independently.

You select the guardrail model from the models available in your playground configuration. The guardrail model can be any running model in your playground; it does not need to be the same model that you use for chat.

When you use multi-model comparison, you can configure guardrails independently for each chat panel. You can compare how the same guardrail configuration behaves across different models, or test different guardrail settings side-by-side.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Configure guardrails in the playground](configure-guardrails-in-the-playground.md)
-   [Enabling AI safety with NeMo Guardrails](../secure/deploying-the-nemo-guardrails-service-with-an-llm.md)
