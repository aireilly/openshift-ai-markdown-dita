---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Offload batch materialization to Spark clusters {#offloading-batch-materialization-to-spark-clusters}

You can offload batch feature materialization to user-managed Apache Spark clusters by configuring the SparkApplication batch engine for Feature Store.

To configure and use the SparkApplication batch engine, complete the following tasks:

1.  Understand the SparkApplication batch engine architecture.
2.  Build a custom Spark driver image with the Feast SDK and required dependencies.
3.  Create a batch-engine `ConfigMap` and reference it from the `FeatureStore` CR.
4.  Trigger remote materialization from a workbench or notebook.
