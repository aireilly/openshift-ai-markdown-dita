---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the MLflow Operator component {#enabling-mlflow-component}

You can enable the MLflow Operator as a managed component in the `DataScienceCluster` object so that the MLflow tracking server and workbench integration are available on the platform. When the MLflow Operator component is enabled, workbench notebooks can use automatic MLflow SDK configuration.

## Prerequisites

-   The Red Hat OpenShift AI Operator is installed on your OpenShift cluster.
-   A `DataScienceCluster` object exists.
-   You have cluster administrator privileges.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Log in to your OpenShift cluster as a cluster administrator:

    ```terminal
    $ oc login --token=__<token>__ --server=__<openshift_cluster_url>__
    ```

2.  Identify the name of the `DataScienceCluster` object:

    ```terminal
    $ oc get datasciencecluster
    ```

3.  Edit the `DataScienceCluster` object to enable the MLflow Operator component:

    ```terminal
    $ oc edit datasciencecluster __<dsc_name>__
    ```

4.  In the `spec.components` section, add or update the `mlflowoperator` field and set `managementState` to `Managed`:

    ```yaml
    spec:
      components:
        # ...
        mlflowoperator:
          managementState: Managed
        # ...
    ```

    !!! note
        The default `managementState` for the `mlflowoperator` component is `Removed`. You must explicitly set it to `Managed` to enable MLflow on the platform.

5.  Save and close the editor.

    When you set `mlflowoperator` to `Managed`, the Red Hat OpenShift AI Operator automatically configures the notebook controller with `MLFLOW_ENABLED=true` and sets the appropriate `GATEWAY_URL` for the cluster.

6.  Create an MLflow CR to deploy a tracking server instance. The MLflow CR structure and namespace requirements depend on the MLflow Operator version. For more information, consult the MLflow Operator documentation for the CR specification.


## Verification

1.  Confirm that the MLflow Operator pod is running:

    ```terminal
    $ oc get pods -n redhat-ods-applications -l app=mlflow-operator --field-selector status.phase=Running
    ```

    The output shows one or more MLflow Operator pods in `Running` status. If the command returns no results, verify that the `mlflowoperator` component `managementState` is set to `Managed` and wait for the Operator pods to start.

2.  Confirm that the `mlflowoperator` component status is `true` in the `DataScienceCluster` object:

    ```terminal
    $ oc get datasciencecluster __<dsc_name>__ -o jsonpath='{.status.installedComponents.mlflowoperator}'
    ```

    The expected output is `true`.


## Additional resources

-   [MLflow dashboard feature flag deprecation](#mlflow-feature-flag-deprecation-notice)
