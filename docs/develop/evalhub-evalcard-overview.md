---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Evaluation cards overview {#evalhub-evalcard-overview}

An evaluation card is a structured JSON document that EvalHub generates when you specify an MLflow experiment or OCI export configuration in the evaluation job request.

Each evaluation card captures the full context of an evaluation: what model was tested, which benchmarks and datasets the evaluation used, and the results and pass or fail outcomes. EvalHub generates one evaluation card per job, regardless of whether the job evaluates a collection or a list of individual benchmarks.

Evaluation cards address three challenges in AI evaluation:

Reproducibility
:   Evaluation results are difficult to reproduce without a record of the exact configuration, infrastructure, and framework versions used. Evaluation cards capture this context so that teams can repeat evaluations with confidence.

Accessibility
:   Without a standardized format, evaluation documentation scatters across MLflow logs, code comments, and informal records. Evaluation cards consolidate this information into a single, discoverable artifact.

Governance
:   Regulatory frameworks such as the EU AI Act and FedRAMP require auditable records of AI system evaluations. Evaluation cards provide a versioned, schema-validated record suitable for compliance workflows.

## When EvalHub generates evaluation cards {#_when_evalhub_generates_evaluation_cards .section}

EvalHub generates an evaluation card as a post-processing step when the evaluation job includes either of the following configurations:

-   MLflow experiment configuration.
-   OCI export configuration.

No evaluation card is generated if neither field is specified.

Each generated card includes metadata, evaluation context, and per-benchmark results with thresholds.

## Additional resources

-   [Configure evaluation card generation](evalhub-configure-evalcard-generation.md)
