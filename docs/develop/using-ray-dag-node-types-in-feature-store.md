---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Ray directed acyclic graph node types in Feature Store {#using-directed-acyclic-graph-node-types-in-feature-store}

Use Ray directed acyclic graph \(DAG\) node types to build scalable, high-performance feature generation workflows. Ray optimizes resources and reduces execution time by handling data partitioning and statically allocating buffers.

**Ray read node**

1.  Reads data from Ray-compatible sources:
    -   Supports Parquet, comma-separated values \(CSV\), and other formats
    -   Handles partitioning and schema inference
    -   Applies field mappings and filters

**Ray join node**

1.  Performs distributed joins:
    -   **Broadcast join**: Use for small data sets \(&lt;100MB\)
    -   **Distributed join**: Use for large data sets with time-based windowing
    -   **Automatic strategy selection:** Based on data set size and cluster resources

**Ray filter node**

1.  Applies filters and time-based constraints:
    -   Time to live \(TTL\)-based filtering
    -   Timestamp range filtering
    -   Custom predicate filtering

**Ray aggregation node**

1.  Handles feature aggregations:
    -   Windowed aggregations
    -   Grouped aggregations
    -   Custom aggregation functions

**Ray transformation node**

1.  Applies feature transformations:
    -   Row-level transformations
    -   Column-level transformations
    -   Custom transformation functions

**Ray write node**

1.  Writes results to various targets:
    -   Online stores
    -   Offline stores
    -   Temporary storage
