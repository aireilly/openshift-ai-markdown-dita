---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Spark compute engine in Feature Store {#spark-compute-engine-in-feature-store}

Use the Spark compute engine to run distributed batch materialization and historical retrieval operations on large-scale data from offline stores.

The Spark compute engine can read various data sources and perform distributed or custom transformations. You can use the engine to perform these tasks: \* Read from various data sources, such as Apache Spark SQL, Google BigQuery, and Snowflake. \* Run distributed feature transformations and aggregations. \* Run custom transformations by using Apache Spark SQL or user-defined functions \(UDFs\).

The `spark.engine` type runs Spark within the Feast server process. If you need to offload batch materialization to external Spark clusters managed by the Kubeflow Spark Operator, use the `spark_application` batch engine type instead. For more information, see *SparkApplication batch engine architecture* in the Additional resources section.

## Additional resources

-   [SparkApplication batch engine architecture](#sparkapplication-batch-engine-architecture_%7Bcontext%7D)
