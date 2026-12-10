---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Tool calling for Distributed Inference with llm-d {#header-tool-calling-for-llmd}

Use tool calling with models served through Distributed Inference with llm-d, so that the model can request external functions such as querying a database, calling an API, or retrieving real-time information during an inference conversation.

The Distributed Inference with llm-d stack passes tool calling parameters through to the vLLM model server unchanged. To use tool calling, configure the vLLM runtime through the `LLMInferenceService` custom resource, send requests with tool calling parameters, and complete the tool-calling loop in your application.

When tool calling fails, check the vLLM runtime configuration first.
