---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Monitor model performance and fairness {#monitor-model-performance-and-fairness}

Use TrustyAI to monitor deployed models for bias and data drift, review fairness metrics, and identify model-quality changes that might require investigation or intervention.

These tools help ensure that your data science and machine learning models are transparent, fair, and reliable.

Configure and set up TrustyAI for your project, and then perform the following checks:

-   **Bias:** Check for unfair patterns or biases in data and model predictions to ensure your model’s decisions are unbiased.
-   **Data drift:** Detect changes in input data distributions over time by comparing the latest real-world data to the original training data. Comparing the data identifies shifts or deviations that could impact model performance, ensuring that the model remains accurate and reliable.

Use TrustyAI to monitor traditional machine learning models for bias and data drift. To monitor generative AI models, deployed model serving infrastructure, and distributed inference metrics, see the additional resources.

## Additional resources

-   [Configure monitoring for the model serving platform](configuring-monitoring-for-the-model-serving-platform.md)
-   [Deploy a Grafana metrics dashboard](deploying-a-grafana-metrics-dashboard.md)
-   [Built-in observability dashboards for llm-d deployments](llmd-observability-dashboards-overview.md)
