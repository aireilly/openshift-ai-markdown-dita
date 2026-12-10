---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Anthropic Messages API compatibility for llm-d deployments {#GUID-cea0411a-a422-4bc0-b222-c67691331c7e}

Send Anthropic Messages API requests to models you serve with llm-d so Anthropic-native SDKs, agents, and coding tools can use your self-hosted models without an OpenAI compatibility layer.

Use the native Messages API when an application, SDK, or agent framework already sends Anthropic-format requests and you want it to use a model that you serve with Distributed Inference with llm-d. The endpoint preserves the Anthropic client contract, so you do not have to port the client to the OpenAI-compatible `/v1/chat/completions` API.

The Messages API is exposed at the `/v1/messages` endpoint. Support depends on the Red Hat OpenShift AI and Red Hat AI Inference builds, the model, and the Distributed Inference topology that you deploy. Confirm that your combination is listed as supported in the compatibility matrix before you send a request.

Support for the native endpoint is separate from Models-as-a-Service provider passthrough and from OpenAI-compatible gateway translation. Do not infer Messages API support from a successful request through either of those paths.

To continue, see [supported-anthropic-messages-api-configurations-for-llmd.md](supported-anthropic-messages-api-configurations-for-llmd.dita) and [making-anthropic-messages-api-requests-to-llmd.md](making-anthropic-messages-api-requests-to-llmd.dita).
