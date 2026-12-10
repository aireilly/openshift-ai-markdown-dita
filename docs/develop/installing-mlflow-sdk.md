---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install and authenticate the MLflow SDK {#installing-and-authenticating-mlflow-sdk}

Install the MLflow SDK and configure authentication for your OpenShift cluster to track machine learning experiments in Red Hat OpenShift AI.

## Prerequisites

-   You have access to a OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) and are able to access MLflow in your OpenShift AI project or MLflow workspace.
-   For the automated authentication method, you have a service account with the appropriate permissions or are running locally.

## Procedure

1.  Install the MLflow SDK:

    ```terminal
    pip install "mlflow[kubernetes]>=3.11"
    ```

2.  Authenticate the SDK by using one of the following methods:

    1.  To use automated authentication, enable the `kubernetes-namespaced` client-side authentication plugin.

        !!! note
            This plugin reads credentials from the mounted service account token when running in a pod, or from the active `kubeconfig` context when running on a workstation. The MLflow workspace is automatically configured by reading either the service account’s namespace or active `kubeconfig` namespace.

        Enter the following commands:

        ```bash
        export MLFLOW_TRACKING_URI="https://<dashboard-url>/mlflow"
        export MLFLOW_TRACKING_AUTH=kubernetes-namespaced
        ```

    2.  To authenticate manually, export your tracking token and project workspace as environment variables. Enter the following commands:

        ```bash
        export MLFLOW_TRACKING_URI="https://<dashboard-url>/mlflow"
        export MLFLOW_TRACKING_TOKEN="$(oc whoami --show-token)"
        export MLFLOW_WORKSPACE="<project-name>"
        ```

        !!! important
            This configuration example is not recommended for production environments.

3.  Optional: To enable direct-to-storage artifact transfers from the MLflow client, enter the following commands:

    ```bash
    export MLFLOW_ENABLE_PROXY_MULTIPART_UPLOAD=true
    export MLFLOW_ENABLE_PROXY_MULTIPART_DOWNLOAD=true
    ```

    When you set these variables, the client attempts to bypass the tracking server for artifact data transfer by requesting server-issued multipart upload credentials and presigned download URLs.

    !!! note
        If your MLflow server does not support these direct-to-storage flows, unset these variables and use the default proxied artifact transfer path.

4.  Optional: To tune multipart artifact transfer thresholds and chunk sizes, enter the following commands:

    ```bash
    export MLFLOW_MULTIPART_UPLOAD_MINIMUM_FILE_SIZE=524288000
    export MLFLOW_MULTIPART_UPLOAD_CHUNK_SIZE=10485760
    export MLFLOW_MULTIPART_DOWNLOAD_CHUNK_SIZE=104857600
    ```

    where:

    `MLFLOW_MULTIPART_UPLOAD_MINIMUM_FILE_SIZE`
    :   Specifies the file size threshold, in bytes, at which the client switches from a single-part upload to a multipart upload.

    `MLFLOW_MULTIPART_UPLOAD_CHUNK_SIZE`
    :   Specifies the size, in bytes, of each multipart upload chunk.

    `MLFLOW_MULTIPART_DOWNLOAD_CHUNK_SIZE`
    :   Specifies the size, in bytes, of each multipart download chunk.

5.  If your OpenShift cluster does not use trusted TLS certificates, enter the following command to disable TLS verification:

    ```bash
    export MLFLOW_TRACKING_INSECURE_TLS=true
    ```


## Verification

-   To verify connectivity, use the following command:

    ```bash
    `python -c "import mlflow; print(mlflow.list_workspaces())"`
    ```

    This command lists the workspaces you can access on the OpenShift cluster.
