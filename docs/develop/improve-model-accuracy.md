---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Improve model accuracy with inference-time scaling {#improve-model-accuracy}

Inference-time scaling \(ITS\) improves the quality of model responses by allocating additional compute at inference time. Instead of generating a single response to a prompt, the model generates multiple candidate outputs and uses a selection strategy to return the best one. This approach produces better results without modifying model weights, at the cost of increased compute per query.

The ITS Hub library provides scaling algorithms that you can use with any model accessible through an OpenAI-compatible API, including models served with vLLM on Red Hat OpenShift AI.
