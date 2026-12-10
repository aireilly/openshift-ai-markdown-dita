---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Implement custom validation logic {#implement-custom-validation-logic}

Enforce your organization’s specific safety policies by implementing custom validation logic that extends NeMo Guardrails beyond the built-in detectors.

Built-in detectors such as Presidio PII detection and regex pattern matching cover common threats, but every organization has unique safety requirements that cannot be expressed as simple patterns or entity lists. A financial services firm must prevent the model from providing personalized investment advice. A telecommunications company must protect internal network architecture details. A healthcare organization must enforce patient privacy rules in every interaction. These policies require context-aware evaluation that understands the intent and content of each message.

NeMo Guardrails provides extensibility mechanisms for implementing custom validation, helping you:

Enforce organization-specific policies
:   Write custom Python action functions that execute your own validation logic within the NeMo Guardrails server, connected to Colang flows that define when and how each action runs.

Handle nuanced content moderation
:   Configure LLM self-check guardrails that use an LLM-as-a-Judge approach to evaluate whether content violates your policies, catching violations that pattern-based detectors cannot detect.

## How OpenShift AI supports custom validation {#_how_openshift_ai_supports_custom_validation .section}

You define validation rules separately from the flows that trigger them. Colang flows control when and how each rail executes, while custom Python actions and self-check prompts evaluate the content. You can combine and reuse these components across guardrail configurations to build layered validation strategies.

To implement custom validation logic, write custom Python action functions with Colang flows to execute business-specific safety checks that are unique to your application.
