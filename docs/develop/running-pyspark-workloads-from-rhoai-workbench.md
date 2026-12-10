---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run PySpark workloads from an OpenShift AI workbench {#running-pyspark-workloads-from-rhoai-workbench}

You can connect to a Spark Connect server from an OpenShift AI Jupyter workbench and run distributed PySpark workloads directly from your notebook. Spark Connect supports DataFrame operations and Spark SQL, so you can process large datasets without managing Spark infrastructure.

## Prerequisites

-   A Spark Connect server is deployed and running on your OpenShift AI cluster. For instructions, see [Deploy a Spark Connect server on OpenShift AI](deploying-spark-connect-server-on-rhoai.md).
-   The ClusterIP Service for the Spark Connect server is available, and you know the Service DNS name.
-   An OpenShift AI Jupyter workbench is running. A minimal Jupyter image with CPU support is sufficient for Spark Connect workloads, such as "Jupyter \| Minimal \| CPU \| Python 3.12".

## Procedure

1.  In your Jupyter notebook, install PySpark and the required dependencies by running the following command in a notebook cell:

    ```terminal
    !pip install -q pyspark==4.0.1 pandas pyarrow grpcio grpcio-status zstandard
    ```

    !!! important
        The PySpark version must match the Spark version used in the Spark Connect server container image. A version mismatch causes connection failures. After the installation completes, restart the notebook kernel so that the new packages take effect.

2.  Construct the Spark Connect URL by using the Service DNS name and port 15002.

    The URL follows this format:

    ```terminal
    sc://<connect_name>-server.<namespace>.svc.cluster.local:15002
    ```

    For a SparkConnect resource named `spark-connect` deployed in `redhat-ods-applications`, the URL is:

    ```terminal
    sc://spark-connect-server.redhat-ods-applications.svc.cluster.local:15002
    ```

3.  Create a `SparkSession` by using the `sc://` connection URL.

    Run the following code in a notebook cell:

    ```python
    from pyspark.sql import SparkSession
    
    spark = SparkSession.builder.remote(
        "sc://spark-connect-server.redhat-ods-applications.svc.cluster.local:15002"
    ).getOrCreate()
    ```

    !!! note
        Replace the `Service` DNS name and namespace if your Spark Connect server is deployed in a different namespace.

4.  Run a PySpark DataFrame workload to verify the connection.

    The following example creates a DataFrame, applies a filter, and displays the results:

    ```python
    data = [("Alice", 34), ("Bob", 45), ("Claire", 66)]
    df = spark.createDataFrame(data, ["Name", "Age"])
    df.filter(df.Age > 40).show()
    ```

    The expected output is as follows:

    ```terminal
    +------+---+
    |  Name|Age|
    +------+---+
    |   Bob| 45|
    |Claire| 66|
    +------+---+
    ```
