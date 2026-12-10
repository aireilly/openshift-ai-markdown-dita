---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# How model experimentation accelerates model selection {#how-model-experimentation-accelerates-model-selection}

The playground provides an interactive environment for evaluating how models respond to your prompts. You can test a single model’s baseline behavior or compare two models side-by-side to find the best fit for your use case.

You can adjust the following parameters to see how they affect response quality, tone, and latency:

Temperature
:   Controls the randomness of the model’s output. Use values between 0 and 2. The temperature value directly influences creativity:

    -   Values near 0: Produce deterministic and factual responses, for objective or factual tasks.
    -   Values around 0.7: A common default for balanced output.
    -   Values near 1: Increase creativity and randomness, for generative or creative tasks.
    -   Values over 1: Typically produce incoherent output.

Streaming
:   Shows the model’s response as it is generated. This is helpful for testing model latency and seeing the model’s progress in real time. When streaming is off, the full response does not render until it is complete.

System instructions
:   Defines the context, persona, or instructions for the model. The playground provides a default prompt that you can review or edit.

When comparing models, multi-model comparison helps you:

-   Evaluate multiple models in a single session instead of configuring separate playground instances.
-   Compare response quality, tone, accuracy, and latency across models with the same prompt.
-   Assess trade-offs between open source and commercial models, or between different versions of the same model.
-   Select the best model for a specific domain or use case.
-   Evaluate how vision-enabled models interpret image input and how Automatic Speech Recognition \(ASR\) models transcribe audio as additional dimensions of model evaluation.

## Additional resources

-   [Test model responses](testing-baseline-model-responses.md)
-   [About the AI assets endpoints page](about-the-ai-assets-endpoints-page.md)
-   [How multimodal input extends model evaluation](how-multimodal-input-extends-model-evaluation.md)
