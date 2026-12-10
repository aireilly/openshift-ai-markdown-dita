---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable MLflow integration for a workbench {#enabling-mlflow-integration-for-workbenches}

You can enable automatic MLflow SDK configuration for a workbench by adding the `opendatahub.io/mlflow-instance` annotation to the notebook resource. When the workbench starts, the platform injects MLflow environment variables and provisions the required RBAC resources.

## Prerequisites

-   A cluster administrator has enabled the MLflow Operator component in the `DataScienceCluster` object. For more information, see [Enable the MLflow Operator component](#enabling-mlflow-component).
-   An MLflow CR has been created in the same namespace as the workbench.
-   The workbench is stopped.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

When you create or update a workbench, the OpenShift AI dashboard automatically adds the MLflow annotation. For this to occur, the following components in the `DataScienceCluster` object must be set to `Managed`:

-   Dashboard
-   MLflow
-   Workbenches

The following procedure is for environments where you manage workbenches through GitOps, Helm charts, or direct YAML manifests without the OpenShift AI dashboard.

## Procedure

1.  Log in to your OpenShift cluster:

    ```terminal
    $ oc login --token=__<token>__ --server=__<openshift_cluster_url>__
    ```

2.  Add the `opendatahub.io/mlflow-instance` annotation to the notebook resource.

    In the following command, replace `<notebook_name>` with the name of your workbench notebook and `<mlflow_instance_name>` with the name of your MLflow instance CR:

    ```terminal
    $ oc annotate notebook -n __<namespace>__ __<notebook_name>__ opendatahub.io/mlflow-instance=__<mlflow_instance_name>__
    ```

    If the MLflow instance name is `mlflow`, the tracking URI path is `/mlflow`. If the instance name is different, the path is `/mlflow-<mlflow_instance_name>`.

    Alternatively, you can add the annotation directly in the notebook resource YAML:

    ```yaml
    apiVersion: kubeflow.org/v1
    kind: Notebook
    metadata:
      name: __<notebook_name>__
      namespace: __<namespace>__
      annotations:
        opendatahub.io/mlflow-instance: "__<mlflow_instance_name>__"
    spec:
      # ...
    ```

3.  Start or restart the workbench so that the environment variables are injected into the new pod.


## Verification

1.  Verify that the MLflow environment variables are present in the running workbench pod.

    First, find the pod name for your notebook:

    ```terminal
    $ oc get pods -n __<namespace>__ -l notebook-name=__<notebook_name>__
    ```

    Then verify that the MLflow environment variables are present, where `<notebook_pod_name>` is the pod name from the previous command and `<notebook_name>` is the notebook resource name:

    ```terminal
    $ oc exec -n __<namespace>__ __<notebook_pod_name>__ -c __<notebook_name>__ -- env | grep MLFLOW
    ```

    The expected output shows the following environment variables:

    ```terminal
    MLFLOW_TRACKING_URI=https://<gateway_hostname>/mlflow
    MLFLOW_K8S_INTEGRATION=true
    MLFLOW_TRACKING_AUTH=kubernetes-namespaced
    ```

    The `<gateway_hostname>` value is cluster-specific and matches the GatewayAPI public endpoint for your cluster.

2.  Verify that the MLflow `RoleBinding` resource exists in the namespace:

    ```terminal
    $ oc get rolebinding -n __<namespace>__ __<notebook_name>__-mlflow
    ```

    The output shows a `RoleBinding` resource referencing the `mlflow-operator-mlflow-integration``ClusterRole` resource.
