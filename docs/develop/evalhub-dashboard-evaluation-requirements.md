---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Requirements for dashboard-based evaluations {#evalhub-dashboard-evaluation-requirements}

The following conditions must be met before you can use the evaluation functionality in the OpenShift AI dashboard:

-   You have enabled the TrustyAI component.
-   You configured MLflow experiment tracking for EvalHub. The comparison view is part of the embedded MLflow interface, so evaluation results must be logged to MLflow.
-   The OpenShift AI dashboard must include the MLflow federated plugin. This plugin provides the embedded MLflow comparison view that EvalHub uses.
-   You have role-based permissions that allow you to do the following:
    -   Get, list, create, update, delete EvalHub resources.
    -   Create and get MLflow experiments.
-   You enabled the Evaluations page in the OpenShift AI dashboard. If it is not visible, set `disableEvalHub` to false in the `OdhDashboardConfig` custom resource \(CR\).

## Additional resources

-   [Enable the TrustyAI component](../observe/enabling-trustyai-component.md)
-   [Configure MLflow experiment tracking](evalhub-configure-mlflow-experiment-tracking.md)
