---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Spark driver image components {#spark-driver-image-components-reference}

The custom Spark driver image for the SparkApplication batch engine must include specific components for the driver pod to run materialization. Use the following tables to verify that your image includes all required and store-specific dependencies.

**Required components**

<table>
<thead>
<tr><th>Component</th><th>Purpose</th><th>Minimum version</th></tr>
</thead>
<tbody>
<tr><td><p>Apache Spark base image</p></td><td><p>Provides the Spark runtime, Java, and <code>spark-submit</code> entrypoint</p></td><td><p>4.0.1</p></td></tr>
<tr><td><p>Feast SDK</p></td><td><p>Runs the Feast materialization logic inside the driver pod</p></td><td><p>0.64.0</p></td></tr>
<tr><td><p><code>PySpark</code></p></td><td><p>Enables distributed data processing through the Spark compute engine</p></td><td><p>4.0.1</p></td></tr>
<tr><td><p><code>PyArrow</code></p></td><td><p>Handles Parquet read/write and data conversion</p></td><td><p>12.0</p></td></tr>
<tr><td><p>Java or OpenJDK</p></td><td><p>Required by the <code>PySpark</code> runtime</p></td><td><p>11 or 17</p></td></tr>
<tr><td><p>hadoop-aws JAR</p></td><td><p>Provides S3A filesystem support for reading and writing data in S3-compatible storage. Required only when using S3 or MinIO-backed data sources.</p></td><td><p>3.4.1</p></td></tr>
<tr><td><p>aws-java-sdk-bundle JAR</p></td><td><p>AWS SDK v1 dependency for the hadoop-aws connector. Required only when using S3 or MinIO-backed data sources.</p></td><td><p>1.12.x</p></td></tr>
<tr><td><p>AWS SDK v2 bundle JAR</p></td><td><p>AWS SDK v2 dependency required by Hadoop 3.4.x. Required only when using S3 or MinIO-backed data sources.</p></td><td><p>2.28.x</p></td></tr>
<tr><td><p><code>main.py</code> at <code>/opt/feast/main.py</code></p></td><td><p><code>SparkApplication</code> driver script that loads configuration and runs materialization tasks</p></td><td><p>N/A</p></td></tr>
</tbody>
</table>

**Store-specific Python packages**

<table>
<thead>
<tr><th>Package</th><th>Required when</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td><p><code>redis</code></p></td><td><p>Online store type is Redis</p></td><td><p>Included with <code>feast[redis]</code> extra</p></td></tr>
<tr><td><p><code>psycopg[binary]</code></p></td><td><p>Online store or SQL registry uses PostgreSQL</p></td><td><p>Use <code>psycopg</code>, not <code>psycopg2</code>. Also required when the registry is SQL on PostgreSQL.</p></td></tr>
<tr><td><p><code>pymilvus</code></p></td><td><p>Online store type is Milvus</p></td><td><p>Required for retrieval-augmented generation (RAG) embedding workloads that use Milvus as the online store</p></td></tr>
<tr><td><p><code>kubernetes</code></p></td><td><p>Always</p></td><td><p>Required so the driver can read the materialization <code>ConfigMap</code> through the Kubernetes API (<code>feast[k8s]</code> extra)</p></td></tr>
</tbody>
</table>

**Hadoop AWS JAR version compatibility**

<table>
<thead>
<tr><th>Spark version and Hadoop version</th><th>Required JARs</th></tr>
</thead>
<tbody>
<tr><td><p>Spark 4.0.1 with Hadoop 3.4.1</p></td><td><p><code>hadoop-aws-3.4.1.jar</code>, <code>aws-java-sdk-bundle-1.12.782.jar</code>, <code>bundle-2.28.4.jar</code></p></td></tr>
<tr><td><p>Spark 3.5.x with Hadoop 3.3.x</p></td><td><p><code>hadoop-aws-3.3.x.jar</code>, <code>aws-java-sdk-bundle-1.12.x.jar</code></p></td></tr>
</tbody>
</table>

!!! note
    The `apache/spark:4.0.1` base image includes Python 3.10, Java 17, and OpenShift UID support. Hadoop 3.4.1 requires both the AWS SDK v1 bundle and the AWS SDK v2 bundle for S3A filesystem operations.
