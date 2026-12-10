---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the Qdrant remote provider in OGX {#configuring-the-qdrant-remote-provider-in-ogx}

To use Qdrant as a remote vector store, configure your `OGXServer` resource with the connection details for your Qdrant service. This configuration enables OGX to store and retrieve embedding vectors using Qdrant in OpenShift AI.

## Prerequisites

-   You have installed and enabled the OGX Operator in OpenShift AI.
-   You have a running Qdrant instance that is accessible from your OpenShift cluster.
-   You have the Qdrant connection details, including the service URL and, if required, an API key.
-   You have permission to create Secrets and modify custom resources in your project.

## About this task

!!! note
    The vector-store embedding model must be present as a static entry in the OGX ConfigMap of the `OGXServer` custom resource. Changing the embedding model restarts the OGX pod.

## Procedure

1.  In the OpenShift web console, switch to the **Administrator** perspective.

2.  Create a Secret that stores the Qdrant connection details used by OGX. This Secret must contain the URL of the Qdrant service and, if required, the API key.

    !!! note
        If you deployed Qdrant by using the procedure in [Deploying a Qdrant vector database](deploying-a-qdrant-vector-database.md), create this Secret separately for the OGX configuration. The Secret created during the Qdrant deployment does not contain the `QDRANT_URL` value required by the OGX provider.

    1.  From the **Project** list, select the project where the `OGXServer` resource is deployed.

    2.  Click **Workloads** → **Secrets**.

    3.  Click **Create** → **From YAML**.

    4.  Paste the following YAML:

        ```yaml
        apiVersion: v1
        kind: Secret
        metadata:
          name: qdrant-connection
        type: Opaque
        stringData:
          QDRANT_URL: "<qdrant_url>"
          QDRANT_API_KEY: "<api_key>"
        ```

    5.  Replace the placeholder values as follows:

        <div>

        -   `<qdrant_url>`: The full URL to the Qdrant service, for example [`http://qdrant-service:6333`](http://qdrant-service:6333). For in-cluster deployments, use the Service name and port. For external deployments, use the external URL.
        -   `<api_key>`: The API key for authenticating with Qdrant. If authentication is not enabled for your Qdrant instance, remove the `QDRANT_API_KEY` entry from both the Secret and the `env` section in the `OGXServer` configuration.

        </div>
    6.  Click **Create**.

3.  Update your `OGXServer` custom resource to reference the Secret and supply the required environment variables.

4.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
    1.  Select the **OGX Operator**.

    2.  Click the **OGXServer** tab.

    3.  Select your `OGXServer` resource.

    4.  Click **YAML**.

    5.  Update the resource to include the following fields.

        !!! note
            The environment variable names and configuration fields used by the Qdrant provider can vary depending on the OGX version included with OpenShift AI. Before applying this configuration, verify that the variables and fields match the supported versions listed in [Supported Configurations for 3.x](https://access.redhat.com/articles/rhoai-supported-configs-3.x).

        ```yaml
        apiVersion: ogx.io/v1beta1
        kind: OGXServer
        metadata:
          name: ogx
        spec:
          server:
            containerSpec:
              env:
                - name: ENABLE_QDRANT
                  value: "true"
                - name: QDRANT_URL
                  valueFrom:
                    secretKeyRef:
                      name: qdrant-connection
                      key: QDRANT_URL
                - name: QDRANT_API_KEY
                  valueFrom:
                    secretKeyRef:
                      name: qdrant-connection
                      key: QDRANT_API_KEY
        ```

    6.  Click **Save**.


## Verification

-   The OGX pod reaches the **Running** state. You can confirm this on the **Workloads** → **Pods** page in the OpenShift web console.
-   The pod logs show that the Qdrant provider initializes successfully and does not report connection errors.
-   Vector operations executed through the OGX API complete successfully, confirming that OGX can communicate with Qdrant.

    For information about performing vector operations, see:

    [Performing vector operations with Qdrant](performing-vector-operations-with-qdrant.md).
