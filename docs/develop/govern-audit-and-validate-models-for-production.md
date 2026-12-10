---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Govern, audit, and validate models for production {#govern-audit-and-validate-models-for-production}

Track model lineage, manage approval lifecycles, and validate compliance posture so you can safely transition trained models from experimental artifacts into production assets.

After a model completes training, it exists as an experimental artifact — useful for evaluation, but not yet ready for production trust. Before you can rely on a model in production, you must answer key questions: Where did this model come from, and what data shaped it? Has it been reviewed and approved? Does it meet fairness and compliance standards? Without structured governance workflows, these questions go unanswered, increasing the risk of deploying models that cannot be audited or that introduce undetected bias.

OpenShift AI provides governance capabilities across the model lifecycle, helping you with the following tasks:

Establish model lineage and provenance
:   Capture the full history of experiments, runs, and parameters behind each model version so that you can trace a production model back to its training origins during audits or investigations.

Control model lifecycle status
:   Archive models and versions that are no longer approved for use, and restore them when needed, so that your registry accurately reflects which artifacts are current and trusted.

Validate deployed models for fairness
:   Monitor production models against bias metrics to document their compliance posture and detect algorithmic deficiencies before they affect outcomes.

OpenShift AI combines experiment tracking, lifecycle management, and bias monitoring into a governance workflow that spans from training through production:

-   Use MLflow to record experiments, runs, parameters, and metrics for each model version, building a lineage record that connects production artifacts to the training decisions that produced them.
-   Configure bias metrics on deployed model endpoints to continuously monitor for fairness, choosing protected attributes, privileged and unprivileged groups, and acceptable thresholds for your compliance requirements.
-   Archive models or individual versions that have been superseded, deprecated, or failed validation, removing them from active view while preserving their registry records for audit purposes.
-   Restore previously archived models or versions when they need to return to active status — for example, after re-evaluation or when a replacement model underperforms.
