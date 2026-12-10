---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy MLflow on your cluster {#installing-mlflow}

To track machine learning experiments in OpenShift AI, use the Red Hat OpenShift AI Operator to deploy a cluster-scoped `mlflow` instance.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift Container Platform
-   You have permission to patch the `DataScienceCluster` resource and apply `MLflow` custom resources.

## Procedure

1.  Log in to the OpenShift cluster by using the CLI.

2.  Enable the MLflow Operator component by patching the `DataScienceCluster` object:

    ```
    $ oc patch datasciencecluster default-dsc \
      --type=merge \
      -p '{"spec":{"components":{"mlflowoperator":{"managementState":"Managed"}}}}'
    ```

3.  For a production-oriented deployment, create a secret that contains the S3-compatible storage credentials for artifact storage:

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: mlflow-s3-credentials
      namespace: redhat-ods-applications
    type: Opaque
    stringData:
      AWS_ACCESS_KEY_ID: "<your_aws_access_key>"
      AWS_SECRET_ACCESS_KEY: "<your_aws_secret_access_key>"
      # Optional: Remove the following fields if they do not apply to your environment.
      AWS_SESSION_TOKEN: "<your_aws_session_token>"
      AWS_DEFAULT_REGION: "<your_aws_region>"
      MLFLOW_S3_ENDPOINT_URL: "<your_s3_endpoint_url>"
    ```

    where:

    `<your_aws_access_key>`
    :   Specifies the access key ID for your S3-compatible storage provider.

    `<your_aws_secret_access_key>`
    :   Specifies the secret access key for your S3-compatible storage provider.

    `<your_aws_session_token>`
    :   Optional. Specifies the session token for temporary credentials. Remove this field if you are using long-lived IAM credentials.

    `<your_aws_region>`
    :   Optional. Specifies the AWS region for the S3 bucket. Remove this field if your storage provider does not require a region.

    `<your_s3_endpoint_url>`
    :   Optional. Specifies the endpoint URL for S3-compatible object storage, for example `https://minio.example.com:9000`. Remove this field if you are using AWS S3.

4.  Create an `MLflow` custom resource \(CR\). Choose the configuration that matches your environment:

    Minimal development or test deployment
    :   Uses SQLite for the backend store and a persistent volume claim \(PVC\) for file-based artifact storage.

        ```yaml
        apiVersion: mlflow.opendatahub.io/v1
        kind: MLflow
        metadata:
          name: mlflow
          namespace: redhat-ods-applications
        spec:
          storage:
            accessModes:
              - ReadWriteOnce
            resources:
              requests:
                storage: 10Gi
          backendStoreUri: "sqlite:////mlflow/mlflow.db"
          artifactsDestination: "file:///mlflow/artifacts"
        ```

        !!! important
            Artifact serving is not supported when `spec.artifactsDestination` uses a `file://` path together with `spec.storage`.

    Production-oriented deployment
    :   Uses PostgreSQL for metadata and S3-compatible object storage for artifacts.

        ```yaml
        apiVersion: mlflow.opendatahub.io/v1
        kind: MLflow
        metadata:
          name: mlflow
          namespace: redhat-ods-applications
        spec:
          replicas: 2
          backendStoreUriFrom:
            name: mlflow-db-credentials
            key: backend-store-uri
          artifactsDestination: "s3://my-mlflow-bucket/artifacts"
          serveArtifacts: true
          envFrom:
            - secretRef:
                name: mlflow-s3-credentials
        ```

    **MLflow Deployment and Artifact Configuration**

    <table>
    <thead>
    <tr><th>Parameter or Feature</th><th>Configuration Details</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>replicas</code></p></td><td><p>Acts as an important scaling knob specifically for production-oriented deployments.</p></td></tr>
    <tr><td><p><code>registryStoreUri</code></p></td><td><p>Defaults to the value of <code>backendStoreUri</code> if not specified. In practice, the same PostgreSQL database is typically utilized for both.</p></td></tr>
    <tr><td><p><code>serveArtifacts</code></p></td><td><p>When enabled, clients log and retrieve artifacts through the MLflow server REST API via the <code>mlflow-artifacts:/</code> proxy URI scheme. If <code>defaultArtifactRoot</code> is not specified while this is enabled, it automatically defaults to <code>mlflow-artifacts:/</code>.</p></td></tr>
    <tr><td><p><code>defaultArtifactRoot</code></p></td><td><p>Defines the directory for storing artifacts for each new experiment. Do not set this to a direct-storage URI (e.g., <code>s3://</code>) when <code>serveArtifacts</code> is enabled; doing so causes clients to bypass the proxy and attempt direct storage access.</p></td></tr>
    <tr><td><p>Artifact Storage Path</p></td><td><p>If no per-project override is configured, artifacts are stored under <code>&lt;default_artifact_root&gt;/workspaces/&lt;project_name&gt;</code>.</p></td></tr>
    </tbody>
    </table>

5.  In the OpenShift AI dashboard navigation bar, click the **Applications** menu.

6.  Confirm that the **MLflow UI** is displayed in the list.

7.  Open the UI, select your workspace, and verify that you can compare runs and visualize metrics.

8.  Alternatively, click **Start Demo**, which loads demo data to compare runs and visualize metrics.
