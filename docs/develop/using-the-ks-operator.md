---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use the Kubeflow Spark Operator {#using-the-ks-operator}

You can run Spark data processing applications in a distributed environment on Red Hat OpenShift AI by using the Kubeflow Spark Operator. You can create custom resources \(CRs\) for specifying, running and surfacing Spark applications.

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have cluster administrator privileges.
-   You have installed the Kubeflow Spark Operator on your OpenShift AI instance.

## About this task

The following procedure explain how to create a custom Spark image and a `SparkApplication` custom resource \(CR\) application.

## Procedure

1.  Create a `ContainerFile` called `spark-image` with the following parameters:

    ```terminal
    FROM apache/spark:4.0.1
    
    LABEL description="Apache Spark image compatible with OpenShift restricted-v2 SCC"
    
    USER root
    
    RUN chgrp -R 0 /opt/spark && \
        chmod -R g=u /opt/spark && \
        mkdir -p /opt/spark/work-dir /opt/spark/logs && \
        chgrp -R 0 /opt/spark/work-dir /opt/spark/logs && \
        chmod -R 775 /opt/spark/work-dir /opt/spark/logs
    
    RUN chmod 1777 /tmp
    
    ENV HOME=/home/spark
    
    RUN mkdir -p /home/spark && \
        chgrp -R 0 /home/spark && \
        chmod -R g=u /home/spark && \
        chmod 775 /home/spark
    ```

2.  Build and tag the image for your registry with the following command:

    ```terminal
    $ podman build -t quay.io//spark-image:4.0.1 -f spark-image
    ```

3.  Push your `spark-image` to the registry:

    ```terminal
    $ podman push quay.io//spark-image:4.0.1
    ```

4.  The `SparkApplication` custom resource definition \(CRD\) allows you to define Spark applications using YAML manifests.

    ```terminal
    $ oc apply -f sparkapplication-example.yaml
    ```

    Example `SparkApplication` custom resource \(CR\):

    ```yaml
    apiVersion: sparkoperator.k8s.io/v1beta2
    kind: SparkApplication
    metadata:
      name: ${APP_NAME}
      namespace: ${APP_NAMESPACE}
    spec:
      type: Scala
      mode: cluster
      image: <your-custom-spark-image>
      imagePullPolicy: IfNotPresent
      mainClass: org.apache.spark.examples.SparkPi
      mainApplicationFile: local:///opt/spark/examples/jars/spark-examples.jar
      arguments:
        - "1000"
      sparkVersion: "4.0.1"
      restartPolicy:
        type: Never
      driver:
        cores: 1
        coreLimit: "1200m"
        memory: "512m"
        labels:
          version: 4.0.1
        serviceAccount: spark-operator-spark
        securityContext: {}
      executor:
        cores: 1
        instances: 1
        memory: "512m"
        labels:
          version: 4.0.1
        securityContext: {}
    ```

    `SparkApplication` CR reference:

    <table>
    <thead>
    <tr><th><b>Field</b></th><th><b>Description</b></th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>namespace</code></p></td><td><p>The namespace to run the Spark application, the default is the <code>redhat-ods-applications</code> namespace. If you want to run a Spark application on a custom namespace, you need to adjust the role binding to match the roles of the default namespace. For more information</p></td></tr>
    <tr><td><p><code>type</code></p></td><td><p>The language of the application. For example, Python, Scala, etc.</p></td></tr>
    <tr><td><p><code>mode</code></p></td><td><p>Deployment mode, example fields include, <code>cluster</code> or <code>client</code>. In cluster mode, the driver runs in a pod.</p></td></tr>
    <tr><td><p><code>image</code></p></td><td><p>The container image to use for the driver and executors. This image must include the Spark v4.0.1 runtime.</p></td></tr>
    <tr><td><p><code>mainApplicationFile</code></p></td><td><p>The entry point path. For example, <code>local:///app/scripts/run_spark_job.py</code>.</p></td></tr>
    <tr><td><p><code>sparkVersion</code></p></td><td><p>The version of Spark to use, the version included must match the image.</p></td></tr>
    <tr><td><p><code>restartPolicy</code></p></td><td><p>Handling of failures. Example fields include: <code>Never</code>, <code>OnFailure</code>, <code>Always</code>.</p></td></tr>
    <tr><td><p><code>driver/executor</code></p></td><td><p>Resource requests (cores, memory), labels, service accounts, and security contexts.</p></td></tr>
    <tr><td><p><code>volumes/volumeMounts</code></p></td><td><p>PVCs for input and output data.</p></td></tr>
    <tr><td><p><code>serviceAccount</code></p></td><td><p>The spark-operator-spark service account is created automatically by the Spark Operator installation and includes the necessary RBAC permissions for Spark drivers to create and manage executor pods.</p></td></tr>
    </tbody>
    </table>

    !!! note
        When using Spark example YAMLs in OpenShift AI, the `runAsGroup` and `runAsUser` parameters must be removed, they may cause jobs to crash in your environment.
