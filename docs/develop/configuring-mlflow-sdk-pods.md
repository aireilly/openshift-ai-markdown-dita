---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure MLflow SDK environment variables for pods {#configuring-mlflow-sdk-environment-variables-for-pods}

When you run a pod, the Kubernetes authentication plugin uses the mounted service account token and namespace to automatically set the workspace.

## Prerequisites

-   You have installed the MLflow SDK.

## About this task

You do not have to call `mlflow.set_workspace()` when you enable the authentication plugin. The plugin derives the workspace from the pod’s service account namespace. You can override the workspace explicitly if you need to target a different project, provided that your service account has the necessary RBAC permissions in that project.

## Procedure

1.  Set the following environment variables in your pod configuration:

    ```bash
    export MLFLOW_TRACKING_URI="https://<dashboard-url>/mlflow"
    export MLFLOW_TRACKING_AUTH=kubernetes-namespaced
    ```


## Verification

1.  Run a Python script by using the following code to confirm that the MLflow SDK successfully connects to the tracking server and logs data:

    ```python
    import mlflow
    
    mlflow.set_experiment("demo-experiment")
    
    with mlflow.start_run():
        mlflow.log_param("framework", "pytorch")
        mlflow.log_metric("accuracy", 0.95)
    ```
