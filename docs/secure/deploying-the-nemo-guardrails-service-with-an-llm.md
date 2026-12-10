---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Deploy the NeMo Guardrails service with an LLM {#deploying-the-nemo-guardrails-service-with-an-llm}

Strengthen model security in Red Hat OpenShift AI by deploying NeMo Guardrails via TrustyAI. Review how to deploy NeMo Guardrails with an LLM for advanced guardrail capabilities including self-check rails.

NeMo Guardrails provides a framework for controlling the input and output of large language models, enabling you to define guardrails for sensitive data detection, content filtering, and custom validation rules.

**Prerequisites**

-   You have installed Red Hat OpenShift AI.
-   You have ensured that the TrustyAI component in your OpenShift AI Data Science Cluster \(DSC\) is set to `Managed`.
-   You have deployed a model on the model-serving platform that you want to add guardrails to.
-   You have cluster administrator permissions or sufficient permissions to create service accounts, secrets, and the `NeMoGuardrails` custom resource in your project namespace.
