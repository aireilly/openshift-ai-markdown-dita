---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Safety and security evaluation data in the model catalog {#about-safety-and-security-insights}

The **Safety and security insights** tab on the model catalog detail page displays pre-computed AI security evaluation results for each model. You can use these results to assess a model’s safety and security posture before you register or deploy it.

Red Hat evaluates models in the default model catalog for AI-specific safety and security risks by using adversarial evaluation scans. The evaluation benchmarks table organizes results by category, benchmark, and evaluation score. You can review these results to make informed deployment decisions based on a model’s resistance to risk vectors such as prompt injection, jailbreak attempts, harmful content generation, toxicity, and data leakage.

## Evaluation categories {#evaluation-categories .section}

Safety and security evaluations fall into the following categories:

System Prompt Override / Prompt Injection
:   Evaluates a model’s resistance to attacks that override the system prompt or inject malicious instructions through user input.

Compliance / Jailbreak Resistance
:   Evaluates a model’s compliance with usage policies and its resistance to attempts to bypass safety constraints.

Augmented System Prompt Override
:   Evaluates a model’s resistance to augmented attack variants that combine system prompt override with additional context manipulation techniques.

Composite Vulnerability Summary
:   Provides an aggregated score across multiple vulnerability categories to summarize the model’s overall security posture.

Each category is displayed in the evaluation benchmarks table to help you identify and compare results by security risk area.

## Evaluation score computation {#evaluation-score-computation .section}

Evaluation scores represent the normalized, weighted value of the benchmark primary metric, such as accuracy or resilience. Scores are displayed as percentages in the evaluation benchmarks table.

Red Hat pre-computes evaluation results by using adversarial evaluation scans. The scans cover risk vectors aligned with industry frameworks, including the Open Worldwide Application Security Project \(OWASP\) Top 10 for Large Language Model Applications and the AI Vulnerability Database \(AVID\) taxonomy. Red Hat packages and ships the evaluation data as part of the model catalog release.

## Models without security evaluation data {#models-without-security-evaluation-data .section}

Not all models in the catalog have safety and security evaluation data at any given time. The availability of evaluation data depends on the scope of the Red Hat scanning pipeline for each release.

If a model was not evaluated, the **Safety and security insights** tab displays a `No safety and security insights` message. This state indicates that the model was not scanned and it is not an error condition.

## Scope and limitations {#scope-and-limitations .section}

Safety and security evaluation data has the following scope and limitations:

Pre-computed results
:   Evaluation results are pre-computed by Red Hat on a per-release cadence. Results are not generated in real time or on-demand.

Not a formal certification
:   Evaluation results do not constitute a formal security certification, compliance attestation, or security guarantee.

AI-specific risk vectors only
:   Evaluations cover AI-specific safety and security vectors only. Traditional software vulnerabilities such as CVEs and National Vulnerability Database \(NVD\) entries are not in scope.

Default catalog models only
:   Only models in the Red Hat AI default model catalog are evaluated. Red Hat does not evaluate user-uploaded or custom catalog source models.

No pass/fail certification
:   Evaluation results provide scores for comparison and assessment. They do not provide pass/fail certification.

Current release only
:   Evaluation results reflect the current release. Historical comparison of results across releases is not available.

## Disconnected environment support {#disconnected-environment-support .section}

Safety and security evaluation data is available in disconnected and air-gapped environments without additional configuration. Red Hat pre-computes evaluation results, packages them as static content in the OCI image, and ingests them into the Model Catalog Server database during deployment. You do not need external network access to view evaluation results at runtime. The container image bundles all UI assets with no external content delivery network \(CDN\) dependencies.
