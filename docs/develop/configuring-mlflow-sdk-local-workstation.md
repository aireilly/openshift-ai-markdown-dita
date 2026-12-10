---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the MLflow SDK for a local workstation {#configuring-mlflow-sdk-local-workstation}

When you run the MLflow SDK on a local workstation, the authentication plugin uses the active kubeconfig context. The plugin takes the workspace from the context namespace and resolves the token from your kubeconfig credentials, including exec-based providers such as `oc login`.

## Prerequisites

-   You have installed the MLflow SDK.
-   You have an active kubeconfig context.

## Procedure

1.  Set the following environment variables to configure the tracking URI and authentication method:

    ```bash
    export MLFLOW_TRACKING_URI="https://<dashboard-url>/mlflow"
    export MLFLOW_TRACKING_AUTH=kubernetes-namespaced
    ```

2.  Optional: If you prefer to set the token and workspace manually, export the following variables:

    ```bash
    export MLFLOW_TRACKING_URI="https://<dashboard-url>/mlflow"
    export MLFLOW_TRACKING_TOKEN="$(oc whoami --show-token)"
    export MLFLOW_WORKSPACE="<project-name>"
    ```
