---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Monitor model bias {#monitoring-model-bias_bias-monitoring}

Use TrustyAI metrics and dashboard charts to detect model bias across protected groups and review measured results.

This means monitoring for algorithmic deficiencies that might skew the outcomes or decisions that the model produces. Importantly, this type of monitoring helps you to ensure that the model is not biased against particular protected groups or features.

Red Hat OpenShift AI provides a set of metrics that help you to monitor your models for bias. You can use the OpenShift AI interface to choose an available metric and then configure model-specific details such as a protected attribute, the privileged and unprivileged groups, the outcome you want to monitor, and a threshold for bias. You then see a chart of the calculated values for a specified number of model inferences.
