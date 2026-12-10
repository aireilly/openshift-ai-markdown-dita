---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Playground overview {#playground-overview}

The generative AI \(gen AI\) playground is an interactive environment within the Red Hat OpenShift AI dashboard where you can prototype and evaluate foundation models, custom models, and Model Context Protocol \(MCP\) servers before you use them in an application.

You can test different configurations, including retrieval augmented generation \(RAG\), to determine the right assets for your use case. After you find an effective configuration, you can retrieve a Python template that serves as a starting point for building and iterating in a local development environment.

The playground interface consists of a chat area and a **Configure** panel. The **Configure** panel is organized into tabs:

-   **Model**: Select a model and adjust parameters such as temperature and streaming. Optionally, select a transcription model for audio upload.
-   **Prompt**: Write, save, and load system instructions.
-   **Knowledge**: Upload files for RAG or select an external vector store.
-   **MCP**: Connect to Model Context Protocol servers and authorize access to their tools.
-   **Guardrails**: If your cluster administrator has enabled guardrails, configure input and output guardrail settings.

!!! note
    Chat history is not preserved if you refresh your browser or end your session. However, you can save your playground configuration, including model selection, inference parameters, prompt, knowledge sources, and MCP servers, as a named reusable agent. Prompts that you save through the **Prompt** tab are stored in MLflow and also persist across sessions. Saving playground agents is a Developer Preview feature.

The playground supports the following workflows:

-   Chat with foundation models and custom-deployed models, including models from external endpoints.
-   Test prompt engineering with RAG by uploading documents or selecting external vector stores as knowledge sources.
-   Compare model responses side by side by opening multiple chat panes.
-   Save and version system instructions as reusable prompts.
-   Upload images to vision-enabled models, upload audio files for speech-to-text transcription, and attach documents for RAG context through the attach menu.
-   Authorize and interact with MCP servers and their tools.
-   \(Technology Preview\) Enable distributed tracing to view inline performance metrics and inspect traces for each chat response.
-   \(Developer Preview\) Save and load playground configurations as named reusable agents.
-   View your playground configuration as Python code that you can copy for use in a local development environment.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Saved agents in the gen AI playground](saved-agents-in-the-gen-ai-playground.md)
-   [How multimodal input extends model evaluation](how-multimodal-input-extends-model-evaluation.md)
