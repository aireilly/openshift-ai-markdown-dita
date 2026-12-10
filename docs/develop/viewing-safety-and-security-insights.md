---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View safety and security insights for a model {#viewing-safety-and-security-insights}

You can view pre-computed safety and security evaluation results for a model in the catalog to assess its security posture before you register or deploy it. The **Safety and security insights** tab displays an evaluation benchmarks table with scores for risk vectors such as prompt injection, jailbreak resistance, and harmful content generation.

## Prerequisites

-   You are logged in to the Red Hat OpenShift AI dashboard.
-   The model registry component is enabled in your OpenShift AI deployment. For more information, see [Enabling the model registry component](enabling-the-model-registry-component.md).

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Catalog**.

2.  Click the name of a model to open the model details page.

3.  Click the **Safety and security insights** tab.

4.  Review the evaluation benchmarks table, which displays the following columns: **Evaluation name**, **Category**, **Benchmark**, and **Evaluation score**.

5.  Review evaluation scores displayed as percentages to assess the model’s security posture across benchmarks.


## Verification

-   The evaluation benchmarks table displays results for the selected model, or the `No safety and security insights` state for models without security evaluation data.
