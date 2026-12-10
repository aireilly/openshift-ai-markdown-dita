---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Ensure AI safety with guardrails {#header-rhoai-3-ensure-ai-safety-with-guardrails}

Configure and operate AI safety guardrails with NeMo Guardrails.

Models deployed in production face safety risks that the models themselves cannot manage. Users can submit inputs containing personally identifiable information such as names, email addresses, or government ID numbers. Adversarial users can attempt prompt injection to override model instructions. Models can generate toxic, biased, or factually dangerous content that violates organizational policies. Without guardrails, these inputs reach the model unfiltered and unsafe responses are returned to end users.

Choosing the right guardrails strategy requires understanding which threats apply to your deployment, which detection mechanisms address those threats, and how guardrails integrate into your model serving workflow.

OpenShift AI provides NeMo Guardrails capabilities managed through the TrustyAI Operator, helping you:

Identify relevant threats for your deployment
:   Understand which AI safety threats apply to your use case, such as PII exposure, prompt injection, or content policy violations, so you can prioritize the right detection strategies.

Select a guardrail configuration
:   Choose built-in detectors, LLM-based rails, or custom validation logic based on your safety requirements and model-serving workflow.

Validate guardrails with minimal setup
:   Deploy a standalone guardrail using built-in detectors to test detection behavior before integrating with your full model serving stack.

Build a foundation for production safety
:   Start with a working guardrail configuration that you can extend with additional detectors, LLM integration, and custom validation rules as your safety requirements evolve.
