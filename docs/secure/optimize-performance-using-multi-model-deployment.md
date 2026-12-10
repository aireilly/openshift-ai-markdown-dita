---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Optimize performance using multi-model deployment {#optimize-performance-using-multi-model-deployment}

Reduce guardrail latency and cost by routing self-check evaluations to smaller, specialized models while reserving your primary model for response generation.

LLM self-check guardrails make additional LLM calls for every request, evaluating both user input and model output against your safety policies. When these evaluations use the same large model that generates responses, each guardrailed request requires multiple calls to a resource-intensive model, increasing latency, token consumption, and infrastructure costs.

NeMo Guardrails supports task-specific model routing, so you can deploy smaller, faster models as judges to lower latency and reduce infrastructure costs without compromising safety.

## How OpenShift AI supports multi-model guardrail deployment {#_how_openshift_ai_supports_multi_model_guardrail_deployment .section}

NeMo Guardrails lets you define separate model entries for different tasks within a single guardrail configuration. Instead of routing all requests to one model, you assign task-specific model types that NeMo Guardrails uses to route self-check prompts to the appropriate endpoint.

To optimize guardrail performance with multi-model deployment:

-   Deploy separate models for inference and self-check evaluation, choosing smaller or specialized models for the judge role.
-   Configure task-specific model types in your NeMo Guardrails ConfigMap, mapping `self_check_input` and `self_check_output` to your judge model endpoints.
-   Test your judge model with realistic examples to verify that it follows self-check prompting instructions accurately.
