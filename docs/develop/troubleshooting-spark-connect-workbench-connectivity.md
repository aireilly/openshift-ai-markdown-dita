---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Troubleshoot Spark Connect workbench connectivity {#troubleshooting-spark-connect-workbench-connectivity}

If you cannot connect to the Spark Connect server from your OpenShift AI workbench, you can diagnose the problem by checking the server pod status, verifying the Service endpoint, and confirming that NetworkPolicy rules allow gRPC traffic on port 15002.

## Prerequisites

-   A Spark Connect server has been deployed. For instructions, see [Deploy a Spark Connect server on OpenShift AI](deploying-spark-connect-server-on-rhoai.md).
-   The OpenShift CLI \(`oc`\) is installed.
-   You have access to the namespace where the Spark Connect server is deployed.

!!! note
    The following commands use `spark-connect-server` as the pod and Service name. The Operator derives these names from the `metadata.name` of your `SparkConnect` custom resource by appending `-server`. If your `SparkConnect` resource uses a different name, replace `spark-connect-server` with `<your_connect_name>-server` in all commands.

## Procedure

1.  Check the Spark Connect server pod status and logs.

    In the following commands, replace `<namespace>` with the namespace where the SparkConnect resource is deployed:

    ```terminal
    $ oc get pods -n <namespace> -l sparkoperator.k8s.io/launched-by-spark-operator=true
    ```

    If the pod is not in `Running` status, inspect the pod events for startup failures:

    ```terminal
    $ oc describe pod spark-connect-server -n <namespace>
    ```

    Check the server logs for error messages:

    ```terminal
    $ oc logs spark-connect-server -n <namespace>
    ```

2.  Verify that the ClusterIP `Service` exists and has the correct selector labels.

    ```terminal
    $ oc get svc -n <namespace> -l sparkoperator.k8s.io/connect-name=spark-connect
    ```

    If no `Service` is returned, verify that the `SparkConnect` custom resource has been applied correctly. The Operator creates the `Service` automatically during reconciliation.

    Inspect the `Service` details to confirm that the selector labels and port match:

    ```terminal
    $ oc describe svc spark-connect-server -n <namespace>
    ```

    The `Service` should select pods with labels `sparkoperator.k8s.io/launched-by-spark-operator: true`, `sparkoperator.k8s.io/connect-name: <connect_name>`, `spark-role: connect-server`, and `spark-version: <spark_version>`. The `Service` exposes ports 7078, 7079, 4040, and 15002.

3.  Verify that the `Service` DNS name resolves from inside the workbench pod.

    Find the workbench pod name:

    ```terminal
    $ oc get pods --all-namespaces -l opendatahub.io/workbenches=true
    ```

    Test DNS resolution from inside the workbench pod. In the following command, replace `<workbench_pod>` and `<workbench_namespace>` with your workbench pod name and namespace:

    ```terminal
    $ oc exec -n <workbench_namespace> <workbench_pod> -- nslookup spark-connect-server.<namespace>.svc.cluster.local
    ```

    If DNS resolution fails, verify that the `Service` exists in the expected namespace.

4.  Verify that the `NetworkPolicy` allows traffic on port 15002 from your workbench.

    Check that the workbench pod has the required label:

    ```terminal
    $ oc get pod <workbench_pod> -n <workbench_namespace> --show-labels | grep opendatahub.io/workbenches
    ```

    Check that the workbench namespace has the required label:

    ```terminal
    $ oc get namespace <workbench_namespace> --show-labels | grep opendatahub.io/dashboard
    ```

    If either label is missing, the `spark-operator-allow-internal``NetworkPolicy` blocks the gRPC traffic. The workbench pod must have the `opendatahub.io/workbenches: "true"` label, and the workbench namespace must have the `opendatahub.io/dashboard: "true"` label.

5.  Test gRPC connectivity from the workbench pod.

    Open a remote shell on the workbench pod and attempt a PySpark connection:

    ```terminal
    $ oc rsh -n <workbench_namespace> <workbench_pod>
    ```

    Inside the shell, run a basic connection test:

    ```python
    python -c "from pyspark.sql import SparkSession; spark = SparkSession.builder.remote('sc://spark-connect-server.<namespace>.svc.cluster.local:15002').getOrCreate(); print(spark.version)"
    ```

    If this command succeeds but the notebook cell fails, restart the notebook kernel to reload the installed packages.
