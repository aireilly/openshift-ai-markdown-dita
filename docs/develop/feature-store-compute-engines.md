---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure compute engines in Feature Store {#feature-store-compute-engines}

You can use compute engines to run feature pipelines on back ends such as Spark, PyArrow, Pandas, or Ray. These pipelines perform transformations, aggregations, joins, and materializations.

Use the compute engine to build and run directed acyclic graphs \(DAGs\), for modular and scalable workflows.

**Available operations:**

-   `materialize()`: Generate features for offline and online stores in batch and stream modes.
-   `get_historical_features()`: Retrieve point-in-time training datasets.

**Key concepts for compute engines**

Understand the following components for better execution of materialization and retrieval tasks:

<table>
<thead>
<tr><th>Concept</th><th>Definition</th></tr>
</thead>
<tbody>
<tr><td><p>Compute engine</p></td><td><p>The interface for executing materialization and retrieval tasks.</p></td></tr>
<tr><td><p>Feature builder</p></td><td><p>Constructs a Directed Acyclic Graphs (DAG), from a feature view definition for a specific backend.</p></td></tr>
<tr><td><p>Feature resolver</p></td><td><p>Arranges tasks in the correct sequence, so each step runs only after its dependencies.</p></td></tr>
<tr><td><p>DAG</p></td><td><p>A DAG operation, such as read, aggregate, or join.</p></td></tr>
<tr><td><p>Execution plan</p></td><td><p>Runs nodes in the correct sequence and saves the results.</p></td></tr>
<tr><td><p>Execution Context</p></td><td><p>Collects configuration, registry, stores, entity data, and node outputs.</p></td></tr>
</tbody>
</table>

**Understanding the feature resolver and builder**

The feature builder starts a feature resolver that extracts a DAG from `FeatureView` definitions, resolving dependencies and ensuring the correct execution order. A `FeatureView` represents a logical data source, whereas a DataSource represents the physical data source.

When defining a feature view, the source can be a physical data source, a derived feature view, or a list of feature views. Use the feature resolver to organize data sources into a directed acyclic graph \(DAG\). The resolver identifies node dependencies to generate the final output. The FeatureBuilder then builds DAG node objects for each operation, such as read, join, filter, or aggregate.

**Supported Compute engines**

<table>
<thead>
<tr><th>Compute engine</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Spark compute engine</p></td><td><p>Distributed DAG execution using Apache Spark. Supports point-in-time joins and large-scale materialization. Integrates with Spark Offline Store and Spark materialization job.</p></td></tr>
<tr><td><p>SparkApplication batch engine</p></td><td><p>Offloads batch materialization to user-managed Apache Spark clusters by using the Kubeflow Spark Operator. Creates <code>SparkApplication</code> custom resources for distributed processing with configurable driver and executor resources. Requires a custom Spark driver image and a network-accessible online store.</p></td></tr>
<tr><td><p>Ray compute engine</p></td><td><p>Provides distributed DAG execution. Enables automatic resource management and optimization. Integrates with Ray Offline Store and Ray Materialization Job.</p></td></tr>
<tr><td><p>Local compute engine</p></td><td><p>Runs on Arrow and a backend you specify, such as Pandas or Polars. Enables local development, testing, or lightweight feature generation. Supports <code>local materialization job</code> and <code>local historical retrieval job</code>.</p></td></tr>
</tbody>
</table>

**Feature builder node details**

Use the feature builder to build a directed acyclic graph \(DAG\) from a feature view definition to determine the operation order. The feature resolver identifies data sources and sorts the nodes to resolve dependencies.

**Feature builder nodes**

<table>
<thead>
<tr><th>Node type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Source read node</p></td><td><p>The process begins by reading the data source.</p></td></tr>
<tr><td><p>Transformation node or join node</p></td><td><p>If a feature transformation is defined, the system applies a transformation node. If there are multiple sources the system applies a join node.</p></td></tr>
<tr><td><p>Filter node</p></td><td><p>The system always includes this node to apply time to live (TTL) parameters or user-defined filters.</p></td></tr>
<tr><td><p>Aggregation node</p></td><td><p>The system applies this node if the feature view includes defined aggregations.</p></td></tr>
<tr><td><p>Deduplication node</p></td><td><p>The system applies this node for <code>get_historical_features</code> requests if no aggregation is defined.</p></td></tr>
<tr><td><p>Validation node</p></td><td><p>The system applies this node if <code>enable_validation</code> is set to true.</p></td></tr>
<tr><td><p>Output</p></td><td><p>Use retrieval output for <code>get_historical_features</code> requests. Use online store write or offline store write, for materialize requests.</p></td></tr>
</tbody>
</table>
