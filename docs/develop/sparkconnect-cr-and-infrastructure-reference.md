---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# SparkConnect custom resource and infrastructure reference {#sparkconnect-cr-and-infrastructure-reference}

You can use the following reference tables to understand the fields in the `SparkConnect` custom resource, the RBAC resources required by the Spark Operator, the `NetworkPolicy` rules for workbench connectivity, and the PySpark client dependencies.

!!! important
    The SparkConnect custom resource is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## SparkConnect custom resource fields {#sparkconnect-custom-resource-fields .section}

The `SparkConnect` custom resource uses the `sparkoperator.k8s.io/v1alpha1` API version. The following table describes the key fields.

**SparkConnect custom resource fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>metadata.name</code></p></td><td><p>String</p></td><td><p>The name of the SparkConnect resource. The Operator uses this value to derive the server pod name and <code>Service</code> name by appending <code>-server</code>.</p></td></tr>
<tr><td><p><code>metadata.namespace</code></p></td><td><p>String</p></td><td><p>The namespace where the SparkConnect server is deployed. If you use a namespace other than <code>redhat-ods-applications</code>, you must manually create RBAC and <code>NetworkPolicy</code> resources.</p></td></tr>
<tr><td><p><code>spec.sparkVersion</code></p></td><td><p>String</p></td><td><p>The version of Apache Spark that the Spark Connect server uses. This value must match the version in the container image.</p></td></tr>
<tr><td><p><code>spec.image</code></p></td><td><p>String</p></td><td><p>Optional. The default container image for the server and executor containers. Per-container images in <code>spec.server.template</code> or <code>spec.executor.template</code> take precedence.</p></td></tr>
<tr><td><p><code>spec.sparkConf</code></p></td><td><p>Map</p></td><td><p>Optional. Spark configuration properties, equivalent to <code>--conf</code> options in <code>spark-submit</code>.</p></td></tr>
<tr><td><p><code>spec.hadoopConf</code></p></td><td><p>Map</p></td><td><p>Optional. Hadoop configuration properties. The Operator automatically adds the <code>spark.hadoop.</code> prefix.</p></td></tr>
<tr><td><p><code>spec.server.template</code></p></td><td><p>PodTemplateSpec</p></td><td><p>The pod template for the Spark Connect server. Use this to configure the container image, resource requests, limits, security context, and service account. Set the service account at <code>spec.server.template.spec.serviceAccountName</code>.</p></td></tr>
<tr><td><p><code>spec.server.service</code></p></td><td><p>Service</p></td><td><p>Optional. Custom <code>Service</code> specification for the Spark Connect server. If omitted, the Operator creates a default ClusterIP <code>Service</code> with ports 7078 (driver-rpc), 7079 (blockmanager), 4040 (web-ui), and 15002 (gRPC).</p></td></tr>
<tr><td><p><code>spec.executor.instances</code></p></td><td><p>Integer</p></td><td><p>The number of executor instances to run. Minimum value is 0.</p></td></tr>
<tr><td><p><code>spec.executor.cores</code></p></td><td><p>Integer</p></td><td><p>The number of CPU cores per executor. Minimum value is 1.</p></td></tr>
<tr><td><p><code>spec.executor.memory</code></p></td><td><p>String</p></td><td><p>The amount of memory per executor, such as <code>512m</code> or <code>1Gi</code>.</p></td></tr>
<tr><td><p><code>spec.executor.template</code></p></td><td><p>PodTemplateSpec</p></td><td><p>The pod template for executor pods. Use this to configure the executor container image and resources.</p></td></tr>
<tr><td><p><code>spec.dynamicAllocation</code></p></td><td><p>Object</p></td><td><p>Optional. Configures dynamic allocation of executors, available since Spark 3.0 with the Kubernetes scheduler backend.</p></td></tr>
</tbody>
</table>

## SparkConnect custom resource example {#sparkconnect-custom-resource-example .section}

The following example creates a SparkConnect server with two executor instances in the `redhat-ods-applications` namespace:

```yaml
apiVersion: sparkoperator.k8s.io/v1alpha1
kind: SparkConnect
metadata:
  name: spark-connect
  namespace: redhat-ods-applications
spec:
  sparkVersion: 4.0.1
  server:
    template:
      spec:
        containers:
        - name: spark-kubernetes-driver
          image: quay.io/opendatahub/data-processing:Spark-v4.0.1
          imagePullPolicy: Always
          resources:
            requests:
              cpu: 1
              memory: 1Gi
            limits:
              cpu: 1
              memory: 1Gi
        serviceAccountName: spark-operator-spark
        securityContext: {}
  executor:
    instances: 2
    cores: 1
    memory: 512m
    template:
      spec:
        containers:
        - name: spark-kubernetes-executor
          image: quay.io/opendatahub/data-processing:Spark-v4.0.1
          imagePullPolicy: Always
        securityContext: {}
```

-   `securityContext: {}` at the pod level delegates security enforcement to the OpenShift restricted-v2 Security Context Constraint. Do not add explicit security context fields such as `runAsNonRoot` or `capabilities.drop`, because OpenShift applies these constraints automatically.
-   `spec.server.template.spec.serviceAccountName` must reference a service account with sufficient RBAC permissions to manage executor pods.

## RBAC resources {#rbac-resources .section}

The Spark Operator creates the following RBAC resources in the `redhat-ods-applications` namespace during initial deployment. If you deploy a SparkConnect server in a different namespace, you must recreate these resources manually.

**ServiceAccount**

<table>
<thead>
<tr><th>Field</th><th>Value</th></tr>
</thead>
<tbody>
<tr><td><p>Name</p></td><td><p><code>spark-operator-spark</code></p></td></tr>
<tr><td><p>Purpose</p></td><td><p>Identity for the Spark Connect server pod and Spark driver, which creates and manages executor pods.</p></td></tr>
</tbody>
</table>

**Role permissions**

<table>
<thead>
<tr><th>API group</th><th>Resources</th><th>Verbs</th></tr>
</thead>
<tbody>
<tr><td><p><code>""</code> (core)</p></td><td><p><code>pods</code>, <code>configmaps</code>, <code>persistentvolumeclaims</code>, <code>services</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code>, <code>create</code>, <code>update</code>, <code>patch</code>, <code>delete</code>, <code>deletecollection</code></p></td></tr>
</tbody>
</table>

**RoleBinding**

<table>
<thead>
<tr><th>Field</th><th>Value</th></tr>
</thead>
<tbody>
<tr><td><p>Name</p></td><td><p><code>spark-role-binding</code></p></td></tr>
<tr><td><p>Role reference</p></td><td><p><code>spark-role</code></p></td></tr>
<tr><td><p>Subject</p></td><td><p>ServiceAccount <code>spark-operator-spark</code></p></td></tr>
</tbody>
</table>

## NetworkPolicy {#networkpolicy .section}

The Spark Operator creates a `NetworkPolicy` named `spark-operator-allow-internal` in the `redhat-ods-applications` namespace. This policy controls ingress traffic to pods launched by the Operator.

**NetworkPolicy ingress rules**

<table>
<thead>
<tr><th>Port</th><th>Protocol</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p>7078</p></td><td><p>TCP</p></td><td><p>Spark driver remote procedure call (RPC) communication between driver and executor pods.</p></td></tr>
<tr><td><p>7079</p></td><td><p>TCP</p></td><td><p>Spark block manager data transfer between pods.</p></td></tr>
<tr><td><p>4040</p></td><td><p>TCP</p></td><td><p>Spark UI for monitoring running applications.</p></td></tr>
<tr><td><p>15002</p></td><td><p>TCP</p></td><td><p>Spark Connect gRPC endpoint for workbench connectivity.</p></td></tr>
</tbody>
</table>

The port 15002 ingress rule allows traffic from:

-   Any pod in the same namespace through `podSelector: {}`.
-   Workbench pods labeled `opendatahub.io/workbenches: "true"` in namespaces labeled `opendatahub.io/dashboard: "true"`. This combination enables workbenches running in rhods-notebooks or other dashboard-managed namespaces to reach the Spark Connect server.

## Auto-created Service {#auto-created-service .section}

When you create a `SparkConnect` custom resource, the Operator automatically creates a ClusterIP `Service`.

**Auto-created Service details**

<table>
<thead>
<tr><th>Field</th><th>Value</th></tr>
</thead>
<tbody>
<tr><td><p>Name</p></td><td><p><code>&lt;connect_name&gt;-server</code>, where <code>&lt;connect_name&gt;</code> is the <code>metadata.name</code> of the SparkConnect resource.</p></td></tr>
<tr><td><p>Type</p></td><td><p>ClusterIP</p></td></tr>
<tr><td><p>Ports</p></td><td><p>7078 (driver-rpc), 7079 (blockmanager), 4040 (web-ui), 15002 (gRPC)</p></td></tr>
<tr><td><p>Selector labels</p></td><td><p><code>sparkoperator.k8s.io/launched-by-spark-operator: true</code>, <code>sparkoperator.k8s.io/connect-name: &lt;connect_name&gt;</code>, <code>spark-role: connect-server</code>, and <code>spark-version: &lt;spark_version&gt;</code></p></td></tr>
<tr><td><p>DNS name</p></td><td><p><code>&lt;connect_name&gt;-server.&lt;namespace&gt;.svc.cluster.local</code></p></td></tr>
</tbody>
</table>

## PySpark client dependencies {#pyspark-client-dependencies .section}

Install the following Python packages in your workbench to connect to the Spark Connect server. The PySpark version must match the Spark version used in the server container image.

**PySpark client dependencies**

<table>
<thead>
<tr><th>Package</th><th>Version</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p><code>pyspark</code></p></td><td><p>4.0.1</p></td><td><p>PySpark client library with Spark Connect support. Must match the server image Spark version.</p></td></tr>
<tr><td><p><code>pandas</code></p></td><td><p>Latest compatible</p></td><td><p>Required for DataFrame interoperability and <code>toPandas()</code> result collection.</p></td></tr>
<tr><td><p><code>pyarrow</code></p></td><td><p>Latest compatible</p></td><td><p>Columnar data interchange between PySpark and pandas.</p></td></tr>
<tr><td><p><code>grpcio</code></p></td><td><p>Latest compatible</p></td><td><p>gRPC client library for the <code>sc://</code> protocol connection.</p></td></tr>
<tr><td><p><code>grpcio-status</code></p></td><td><p>Latest compatible</p></td><td><p>gRPC status code handling for error reporting.</p></td></tr>
<tr><td><p><code>zstandard</code></p></td><td><p>Latest compatible</p></td><td><p>Zstandard compression support for Spark Connect protocol communication.</p></td></tr>
</tbody>
</table>
