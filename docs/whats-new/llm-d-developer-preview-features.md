---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# llm-d {#llm-d-developer-preview-features}

llm-d in Red Hat OpenShift AI 3.6 includes the following developer preview features.

Text-to-Speech Serving Through llm-d
:   Platform Operators can deploy text-to-speech models through llm-d and serve audio output, including streaming, for multilingual voice, accessibility, and interactive voice applications. Requests route to healthy backends with configurable timeouts and documented failure behavior, and platform teams monitor TTS workloads through the same observability surface they use for text inference.

Image Generation and Editing Serving Through llm-d
:   Platform Operators can deploy image generation and editing models through llm-d alongside text inference workloads. Both modalities share the same operational surface for routing, timeout configuration, observability, and failure handling.
