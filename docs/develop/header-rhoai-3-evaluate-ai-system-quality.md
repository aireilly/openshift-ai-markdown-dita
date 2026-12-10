---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Evaluate AI system quality {#header-rhoai-3-evaluate-ai-system-quality}

Validate model performance, safety, and retrieval quality before production deployment to establish quality gates and make evidence-based decisions about which models are ready to serve.

Systematic evaluation across multiple dimensions helps you:

Establish quality gates
:   Define measurable performance thresholds so you can objectively determine when a model meets your production standards.

Compare candidates with data
:   Benchmark models side-by-side on standardized tasks so you can select the best candidate based on evidence, not intuition.

Catch safety vulnerabilities early
:   Test models against adversarial inputs and harmful content categories before users are exposed.

Maintain quality over time
:   Track evaluation results across model versions so you can detect regressions and decide when to retrain.

## How AI system evaluation works in OpenShift AI {#_how_ai_system_evaluation_works_in_openshift_ai .section}

OpenShift AI provides evaluation tools that cover LLM benchmarking, RAG quality assessment, and automated safety testing. You can run evaluations through a centralized API or directly from code, and track results alongside your experiment data.

-   Review the TrustyAI evaluation tools available in OpenShift AI, including EvalHub, LM-Eval, RAGAS, and OGX, and identify which tools address your evaluation needs.
-   Understand the EvalHub evaluation orchestration service, its core components, and how evaluation jobs flow through the platform to run benchmarks against your models at scale.
