---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Monitor data drift {#monitoring-data-drift_drift-monitoring}

Data drift refers to changes that occur in the distribution of incoming data that differ significantly from the data on which the model was originally trained.

This distributional shift can cause model performance to become unreliable, because machine learning models rely heavily on the patterns in their training data.

Detecting data drift helps ensure that your models continue to perform as expected and that they remain accurate and reliable. Trusty AI measures the statistical alignment between a model’s training data and its incoming inference data using specialized metrics.

Metrics for drift detection include:

-   Mean-Shift
-   FourierMMD
-   Kolmogorov-Smirnov
-   ApproxKSTest
