---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Evaluation run comparison limitations {#evalhub-comparison-limitations}

Review limitations for comparing evaluation runs in the OpenShift AI dashboard.

The following limitations apply to the evaluation run comparison view:

No score direction indicators
:   The comparison view does not indicate whether a higher or lower metric value is better. Metric direction, such as the `lower_is_better` flag set in benchmark configurations, is not reflected in the MLflow comparison view. You must interpret metric changes based on your knowledge of each benchmark.

No pass or fail thresholds
:   Pass criteria and thresholds that you configure in EvalHub are not displayed in the comparison view. The comparison shows raw metric values without indicating whether a run passed or failed a threshold.

No benchmark grouping for suites
:   When you compare runs that used benchmark suites, the comparison view does not group metrics by benchmark within the suite. Metrics are displayed as a flat list of key-value pairs.

No export capability
:   You cannot export comparison results to a file. To share comparison results, use the comparison view URL.

Generic key-value display
:   The MLflow comparison view displays parameters and metrics as generic key-value pairs. EvalHub-specific metadata, such as benchmark categories, provider information, and collection structure, is not reflected in the comparison layout.
