---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Find detector types and configuration patterns {#find-detector-types-and-configuration-patterns}

Start with proven configurations for common safety use cases such as PII detection, jailbreak prevention, and content moderation, rather than designing guardrail logic from scratch.

NeMo Guardrails includes many detection flows with different infrastructure requirements: some run self-contained within the guardrails pod, some require LLM calls, and some depend on external services. Selecting the right flows for a given use case and understanding their dependencies is essential to building a working guardrail configuration efficiently.

The NeMo Guardrails library includes input, output, and retrieval flows that you can combine in your configuration. Each flow documents its dependencies, so you can choose detectors that match your infrastructure constraints.
