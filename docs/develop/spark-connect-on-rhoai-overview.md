---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Spark Connect on OpenShift AI {#spark-connect-on-rhoai-overview}

You can run distributed Apache Spark workloads directly from OpenShift AI Jupyter workbenches by using Spark Connect and the Kubeflow Spark Operator. Spark Connect provides a gRPC-based client/server architecture that decouples the PySpark client in your notebook from the Spark driver, so you can submit and monitor Spark jobs without managing Spark infrastructure or requiring cluster-level permissions.

## How the Kubeflow Spark Operator manages Spark Connect {#how-the-kubeflow-spark-operator-manages-spark-connect .section}

The Kubeflow Spark Operator automates the lifecycle of Spark Connect servers on OpenShift AI. When you create a `SparkConnect` custom resource, the Operator provisions the following resources automatically:

-   A `ConfigMap` with the executor pod template.
-   A server pod that runs the Spark Connect driver process.
-   A ClusterIP `Service` that exposes the server with a stable DNS name, including ports for Spark internal communication \(7078, 7079, 4040\) and the gRPC endpoint \(15002\).

The auto-created `Service` follows the naming convention `<connect_name>-server`, where `<connect_name>` is the `metadata.name` value from your `SparkConnect` custom resource. The full DNS name is `<connect_name>-server.<namespace>.svc.cluster.local`.

You do not need to create a `Service` manually. The Operator creates and manages it as part of the `SparkConnect` resource reconciliation.

## Additional resources

-   [Apache Spark Connect Overview](https://spark.apache.org/docs/4.0.1/spark-connect-overview.html)
