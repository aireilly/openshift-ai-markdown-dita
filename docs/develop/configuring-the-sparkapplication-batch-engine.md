---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the SparkApplication batch engine {#configuring-the-sparkapplication-batch-engine}

You can configure the SparkApplication batch engine for Feature Store by creating a batch-engine ConfigMap and referencing it from the FeatureStore custom resource.

## Prerequisites

-   The Kubeflow Spark Operator is installed on the OpenShift cluster and is configured to watch the namespace where `SparkApplication` CRs run.
-   A network-accessible online store such as Redis or PostgreSQL is deployed and reachable from Spark driver pods.
-   A SQL-based or Snowflake-based registry is configured for the Feature Store instance. File-based registries are not supported.
-   A custom Spark driver image is built and pushed to a container registry accessible from the cluster. For more information, see [Build a custom Spark driver image for Feature Store](#building-a-spark-driver-image-for-feature-store_%7Bcontext%7D).

## Procedure

1.  Create a `ConfigMap` that defines the SparkApplication batch engine configuration:

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: feast-batch-engine-config
      namespace: <feast_namespace>
    data:
      config: |
        type: spark_application
        image: <registry>/<namespace>/feast-spark-driver:_<tag>_
        namespace: <spark_namespace>
        executor_instances: 2
        driver_memory: "2g"
        executor_memory: "2g"
        spark_version: "4.0.1"
        spark_conf:
          spark.kubernetes.driver.request.cores: "200m"
          spark.kubernetes.executor.request.cores: "200m"
    ```

    where:

    `<feast_namespace>`
    :   Specifies the namespace where the `FeatureStore` CR is deployed.

    `<registry>/<namespace>/feast-spark-driver:_<tag>_`
    :   Specifies the full image reference for your custom Spark driver image.

    `<spark_namespace>`
    :   Specifies the namespace where `SparkApplication` CRs and driver pods run. For automatic RBAC created by the Feast Operator to apply, set this to the same namespace as the `FeatureStore` CR. Cross-namespace Spark jobs require additional, manual RBAC outside the Operator.

        !!! note
            It is not necessary to set the `service_account` field in the `ConfigMap`. The Feast Operator automatically creates a `feast-<featurestore_name>-batch-driver``ServiceAccount` in the Feature Store namespace and injects it into the `SparkApplication` configuration.

2.  Apply the `ConfigMap` that you created:

    ```terminal
    $ oc apply -f feast-batch-engine-config.yaml
    ```

    Verify that the `ConfigMap` was created:

    ```terminal
    $ oc get configmap feast-batch-engine-config -n <feast_namespace>
    ```

3.  Create or update the `FeatureStore` CR to reference the `ConfigMap` that you created. The `ConfigMap` name is user-defined; this procedure uses `feast-batch-engine-config` as an example:

    ```yaml
    apiVersion: feast.dev/v1
    kind: FeatureStore
    metadata:
      name: <featurestore_name>
      namespace: <feast_namespace>
    spec:
      batchEngine:
        configMapRef:
          name: feast-batch-engine-config
        configMapKey: config
    ```

    where:

    `<featurestore_name>`
    :   Specifies the name of the `FeatureStore` instance.

    `<feast_namespace>`
    :   Specifies the namespace where the `FeatureStore` CR is deployed.

4.  If the `feast-apply` init container needs a Spark-capable image to validate `SparkSource` data sources, set the `spec.services.initImage` field on the `FeatureStore` CR:

    ```yaml
    spec:
      services:
        initImage: <registry>/<namespace>/feast-spark-driver:_<tag>_
    ```

    This step is required only when your feature definitions use `SparkSource` data sources that require a Java Virtual Machine for validation during `feast apply`.

5.  Apply the `FeatureStore` CR:

    ```terminal
    $ oc apply -f featurestore.yaml
    ```

6.  Wait for the Feast Operator to reconcile the `FeatureStore` CR. Reconciliation typically completes within about 1 to 2 minutes:

    ```terminal
    $ oc get featurestore -n <feast_namespace> -w
    ```

    The `FeatureStore` status changes to `Ready` when reconciliation is complete.


## Verification

1.  Verify that the Feast Operator created the batch-driver `ServiceAccount` in the Feature Store namespace:

    ```terminal
    $ oc get serviceaccount feast-<featurestore_name>-batch-driver -n <feast_namespace>
    ```

2.  Verify that the Feast Operator created the batch-driver `RoleBinding` in the Feature Store namespace:

    ```terminal
    $ oc get rolebinding feast-<featurestore_name>-batch-driver -n <feast_namespace>
    ```

3.  Verify that the Feast online server `Deployment` is running:

    ```terminal
    $ oc get deploy feast-<featurestore_name>-online -n <feast_namespace>
    ```

    Example output for a healthy online `Deployment`:

    ```
    NAME                    READY   UP-TO-DATE   AVAILABLE   AGE
    feast-sample-online     1/1     1            1           3m
    ```

4.  Verify that the Feast Operator created the batch-engine `Role` for the Feast server in the Feature Store namespace:

    ```terminal
    $ oc get role feast-<featurestore_name>-batch-engine -n <feast_namespace>
    ```

    Example output:

    ```
    NAME                        CREATED AT
    feast-sample-batch-engine   2026-08-12T10:15:00Z
    ```

    This `Role` grants the Feast server permission to create `SparkApplication` CRs and `ConfigMap` resources in that namespace.
