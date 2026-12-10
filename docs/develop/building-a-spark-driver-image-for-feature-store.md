---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Build a custom Spark driver image for Feature Store {#building-a-spark-driver-image-for-feature-store}

You can build a custom Spark driver image that includes the Feast SDK, `PySpark`, and required dependencies for the SparkApplication batch engine. The Kubeflow Spark Operator uses this image to run the driver pod that executes batch materialization.

## Prerequisites

-   Docker or Podman is installed on your workstation.
-   You have access to a container registry where you can push images.
-   The base Apache Spark image `apache/spark:4.0.1` is accessible from your build environment.

## About this task

No pre-built image is available for the `SparkApplication` batch engine. You must build a custom image that includes the Feast SDK, the driver script, and any store-specific Python packages for your online store type.

## Procedure

1.  Create a `Dockerfile` with the following content:

    ```dockerfile
    FROM apache/spark:4.0.1
    
    USER root
    
    # Install the Feast SDK with required extras (minimum version that includes spark_application)
    # kubernetes is required so the driver can read its ConfigMap from the Kubernetes API.
    RUN pip install --no-cache-dir \
        "feast[redis,k8s]>=0.64.0" \
        pyspark pyarrow pyyaml kubernetes tqdm
    
    # Download Hadoop AWS JARs for S3A filesystem support.
    # Required only when using S3 or MinIO-backed data sources.
    # Omit these JARs if your offline store uses HDFS, PostgreSQL, or PVC-mounted local storage.
    RUN curl -sL https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-aws/3.4.1/hadoop-aws-3.4.1.jar \
        -o /opt/spark/jars/hadoop-aws-3.4.1.jar && \
        curl -sL https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/1.12.782/aws-java-sdk-bundle-1.12.782.jar \
        -o /opt/spark/jars/aws-java-sdk-bundle-1.12.782.jar && \
        curl -sL https://repo1.maven.org/maven2/software/amazon/awssdk/bundle/2.28.4/bundle-2.28.4.jar \
        -o /opt/spark/jars/bundle-2.28.4.jar
    
    # Copy the Feast SparkApplication driver script
    COPY <main.py> /opt/feast/main.py
    
    USER spark
    ```

    where:

    `<main.py>`
    :   Specifies the path to the `main.py` driver script. The driver script is included in the Feast SDK source tree at `sdk/python/feast/infra/compute_engines/spark_application/main.py`. Clone the Feast SDK repository and copy this file to your build context:

        ```terminal
        $ git clone --depth 1 https://github.com/feast-dev/feast.git
        $ cp feast/sdk/python/feast/infra/compute_engines/spark_application/main.py .
        ```

2.  If your online store requires additional Python packages, add them to the `pip install` command in the `Dockerfile`.

    Add the packages that match your online store type:

    -   For Redis: `redis` is included with `feast[redis]`.
    -   For PostgreSQL online store or SQL registry: Add `psycopg[binary]` \(or `psycopg[binary,pool]`\) to the `pip install` command.
    -   For Milvus: Add `pymilvus` to the `pip install` command.
    -   The `k8s` extra \(or an explicit `kubernetes` package\) is required so the driver can read the job `ConfigMap`.
3.  Build the container image:

    ```terminal
    $ podman build -t <registry>/<namespace>/feast-spark-driver:_<tag>_ .
    ```

    where:

    `<registry>`
    :   Specifies the hostname of your container registry.

    `<namespace>`
    :   Specifies the namespace or organization in your registry.

    `<tag>`
    :   Specifies the image tag.

4.  Push the image to your container registry:

    ```terminal
    $ podman push <registry>/<namespace>/feast-spark-driver:_<tag>_
    ```

5.  If your OpenShift cluster requires image pull secrets to access the registry, create a pull secret in the namespace where `SparkApplication` CRs run:

    ```terminal
    $ oc create secret docker-registry feast-spark-pull-secret \
        --docker-server=<registry> \
        --docker-username=<username> \
        --docker-password=<password> \
        -n <namespace>
    ```


## Verification

-   Verify that the image has the required components by running a container and checking the installed packages:

    ```terminal
    $ podman run --rm <registry>/<namespace>/feast-spark-driver:_<tag>_ pip list | grep -E "feast|pyspark|pyarrow"
    ```

    The output shows the installed versions of the Feast SDK, `PySpark`, and `PyArrow`.

-   Verify that the driver script is present at the expected path:

    ```terminal
    $ podman run --rm <registry>/<namespace>/feast-spark-driver:_<tag>_ ls -la /opt/feast/main.py
    ```

    Example output:

    ```
    -rw-r--r--. 1 185 185 2048 Aug 12 10:15 /opt/feast/main.py
    ```

-   Verify that the Hadoop AWS JARs are installed:

    ```terminal
    $ podman run --rm <registry>/<namespace>/feast-spark-driver:_<tag>_ ls /opt/spark/jars/hadoop-aws*
    ```

    Example output:

    ```
    /opt/spark/jars/hadoop-aws-3.4.1.jar
    ```

    The exact version string in the file name can differ from this example. A successful check returns at least one `hadoop-aws*.jar` file.


!!! note
    In disconnected environments, you must mirror the base Apache Spark image and all JAR dependencies to an internal registry before building the custom image.
