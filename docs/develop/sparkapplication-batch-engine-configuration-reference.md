---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# SparkApplication batch engine configuration options {#sparkapplication-batch-engine-configuration-reference}

You can configure the SparkApplication batch engine by setting parameters in the batch-engine `ConfigMap`. The Feast Operator reads these parameters and passes them to the Feast server during reconciliation.

## Batch-engine `ConfigMap` parameters {#_batch_engine_configmap_parameters .section}

The following table lists all available parameters for the `spark_application` batch engine `ConfigMap`.

**Required parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>type</code></p></td><td><p>String</p></td><td><p>N/A</p></td><td><p>Must be set to <code>spark_application</code>.</p></td></tr>
<tr><td><p><code>image</code></p></td><td><p>String</p></td><td><p>None, required</p></td><td><p>The container image for the <code>SparkApplication</code> driver and executor pods. No default image is available. You must build a custom image that includes the Feast SDK and required dependencies.</p></td></tr>
<tr><td><p><code>namespace</code></p></td><td><p>String</p></td><td><p><code>default</code></p></td><td><p>The Kubernetes namespace where <code>SparkApplication</code> CRs and driver pods run.</p></td></tr>
</tbody>
</table>

**Spark resource parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spark_version</code></p></td><td><p>String</p></td><td><p><code>4.0.1</code></p></td><td><p>The Spark version string. The specified version must match the Spark version in the driver image.</p></td></tr>
<tr><td><p><code>driver_cores</code></p></td><td><p>Integer</p></td><td><p><code>1</code></p></td><td><p>The number of CPU cores allocated to the driver pod.</p></td></tr>
<tr><td><p><code>driver_memory</code></p></td><td><p>String</p></td><td><p><code>1g</code></p></td><td><p>The amount of memory allocated to the driver pod.</p></td></tr>
<tr><td><p><code>executor_instances</code></p></td><td><p>Integer</p></td><td><p><code>1</code></p></td><td><p>The number of executor pods. The value must be at least <code>1</code>.</p></td></tr>
<tr><td><p><code>executor_cores</code></p></td><td><p>Integer</p></td><td><p><code>1</code></p></td><td><p>The number of CPU cores allocated to each executor pod.</p></td></tr>
<tr><td><p><code>executor_memory</code></p></td><td><p>String</p></td><td><p><code>1g</code></p></td><td><p>The amount of memory allocated to each executor pod.</p></td></tr>
</tbody>
</table>

**Job lifecycle parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>job_timeout_seconds</code></p></td><td><p>Integer</p></td><td><p><code>3600</code></p></td><td><p>The maximum time in seconds to wait for the <code>SparkApplication</code> to complete. The Feast server cleans up the <code>SparkApplication</code> CR and reports an error if this timeout expires.</p></td></tr>
<tr><td><p><code>poll_interval_seconds</code></p></td><td><p>Integer</p></td><td><p><code>10</code></p></td><td><p>The interval in seconds between status polls of the <code>SparkApplication</code> CR.</p></td></tr>
<tr><td><p><code>ttl_seconds_after_finished</code></p></td><td><p>Integer</p></td><td><p><code>3600</code></p></td><td><p>The time in seconds to retain the <code>SparkApplication</code> CR after the job finishes. After this period, the Spark Operator deletes the CR.</p></td></tr>
<tr><td><p><code>restart_policy</code></p></td><td><p>String</p></td><td><p><code>Never</code></p></td><td><p>The restart policy for the <code>SparkApplication</code>. Valid values are <code>Never</code> and <code>OnFailure</code>.</p></td></tr>
<tr><td><p><code>max_retries</code></p></td><td><p>Integer</p></td><td><p><code>3</code></p></td><td><p>The maximum number of retry attempts when <code>restart_policy</code> is set to <code>OnFailure</code>.</p></td></tr>
<tr><td><p><code>concurrency</code></p></td><td><p>Integer</p></td><td><p><code>1</code></p></td><td><p>The number of feature views to materialize concurrently within a single <code>SparkApplication</code> pod. When greater than 1, the driver uses parallel threads with a Spark FAIR scheduler.</p></td></tr>
</tbody>
</table>

**Advanced parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spark_conf</code></p></td><td><p>Map of strings</p></td><td><p>None</p></td><td><p>Spark configuration properties applied to the <code>SparkApplication</code> CR. Use this field to set <code>spark.hadoop.*</code> properties for S3A configuration, <code>spark.kubernetes.driver.request.cores</code> for fractional CPU requests, and other Spark settings.</p></td></tr>
<tr><td><p><code>env_from</code></p></td><td><p>List of maps</p></td><td><p>None</p></td><td><p><code>envFrom</code> references for credential injection into driver and executor pods. Each entry can reference a <code>secretRef</code> or <code>configMapRef</code> for injecting environment variables such as S3 credentials.</p></td></tr>
<tr><td><p><code>labels</code></p></td><td><p>Map of strings</p></td><td><p>None</p></td><td><p>Additional labels applied to <code>SparkApplication</code> CRs.</p></td></tr>
<tr><td><p><code>image_pull_secrets</code></p></td><td><p>List of strings</p></td><td><p>None</p></td><td><p>Image pull secret names for pulling the driver image from a private registry.</p></td></tr>
<tr><td><p><code>volumes</code></p></td><td><p>List of maps</p></td><td><p>None</p></td><td><p>Additional volume specifications for driver and executor pods, such as <code>PersistentVolumeClaim</code> references for local data sources.</p></td></tr>
<tr><td><p><code>volume_mounts</code></p></td><td><p>List of maps</p></td><td><p>None</p></td><td><p>Volume mount specifications applied to both driver and executor pods.</p></td></tr>
<tr><td><p><code>node_selector</code></p></td><td><p>Map of strings</p></td><td><p>None</p></td><td><p>Node selector labels for scheduling driver and executor pods on specific nodes.</p></td></tr>
<tr><td><p><code>tolerations</code></p></td><td><p>List of maps</p></td><td><p>None</p></td><td><p>Tolerations for scheduling driver and executor pods on tainted nodes.</p></td></tr>
<tr><td><p><code>queue_name</code></p></td><td><p>String</p></td><td><p>None</p></td><td><p>Kueue queue name for workload management. When set, the <code>SparkApplication</code> CR includes a <code>kueue.x-k8s.io/queue-name</code> label. Kueue integration for <code>SparkApplication</code> workloads requires a compatible version of the Kubeflow Spark Operator with <code>SparkApplication</code> admission support.</p></td></tr>
<tr><td><p><code>service_account</code></p></td><td><p>String</p></td><td><p>Empty (Operator default)</p></td><td><p>Driver <code>ServiceAccount</code> name. Leave unset so the Feast Operator injects <code>feast-&lt;featurestore_name&gt;-batch-driver</code>. Set only if you manage a custom ServiceAccount yourself.</p></td></tr>
<tr><td><p><code>hadoop_conf</code></p></td><td><p>Map of strings</p></td><td><p>None</p></td><td><p>Hadoop configuration properties passed into the <code>SparkApplication</code> CR.</p></td></tr>
<tr><td><p><code>env</code></p></td><td><p>List of maps</p></td><td><p>None</p></td><td><p>Additional environment variables for the driver pod. Each entry must include <code>name</code> and either <code>value</code> or <code>valueFrom</code>.</p></td></tr>
<tr><td><p><code>py_files</code></p></td><td><p>List of strings</p></td><td><p>None</p></td><td><p>Additional Python files distributed to the Spark driver and executors.</p></td></tr>
</tbody>
</table>

## Sample `FeatureStore` CR with batch engine {#_sample_featurestore_cr_with_batch_engine .section}

The following example shows a `FeatureStore` CR that references a batch-engine `ConfigMap`.

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: my-feast
  namespace: feast
spec:
  batchEngine:
    configMapRef:
      name: feast-batch-engine-config
    configMapKey: config
```

## Sample batch-engine <codeph>ConfigMap</codeph> {#_sample_batch_engine_configmap .section}

The following example shows a batch-engine `ConfigMap` with typical configuration for a production deployment.

```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: feast-batch-engine-config
  namespace: feast
data:
  config: |
    type: spark_application
    image: registry.example.com/feast/spark-driver:v0.64.0
    namespace: feast-jobs
    spark_version: "4.0.1"
    driver_memory: "4g"
    executor_instances: 3
    executor_cores: 2
    executor_memory: "8g"
    spark_conf:
      spark.kubernetes.driver.request.cores: "500m"
      spark.kubernetes.executor.request.cores: "500m"
      spark.hadoop.fs.s3a.endpoint: "http://minio.feast.svc:9000"
      spark.hadoop.fs.s3a.path.style.access: "true"
    env_from:
      - secretRef:
          name: s3-credentials
```
