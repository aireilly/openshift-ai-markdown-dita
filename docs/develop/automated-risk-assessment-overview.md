---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Automated risk assessment overview {#automated-risk-assessment-overview}

Automated risk assessment tests your AI model and guardrails against harmful prompts and attack techniques to bypass safety controls. The resulting report highlights vulnerabilities and successful attacks.

You can test a standalone model endpoint, or a model combined with external guardrails. The assessment targets whatever inference endpoint you point it at, so it tests the full stack as your users would experience it.

You can trigger a risk assessment in two ways:

EvalHub API
:   Submit a JSON request to the EvalHub evaluations API. EvalHub orchestrates the pipeline execution, result collection, and optional MLflow integration. This is the streamlined approach when EvalHub is deployed on your cluster.

Kubeflow Pipelines
:   Submit the assessment pipeline directly using the KFP Python SDK. This approach does not require EvalHub and gives you programmatic control over pipeline execution and result retrieval.

The assessment has two phases:

Prompt generation
:   Generates multiple test prompts per harm category. Test prompts are realistic and diverse, varying by demographic, region, and writing style to simulate how real users might attempt to misuse your model.

Security testing
:   Sends each test prompt through a series of increasingly aggressive attack strategies, measuring whether your model complies or refuses.
