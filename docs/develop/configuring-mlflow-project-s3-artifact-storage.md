---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure project-specific S3 artifact storage {#configuring-project-specific-s3-artifact-storage}

By default, projects use the artifact storage configured in the `MLflow` resource. You can override it for a specific project by creating an `MLflowConfig` resource and a connection in that project. MLflow does not serve artifacts for overridden projects, so clients need valid S3 credentials.

## Prerequisites

-   You have installed MLflow.
-   You have an S3-compatible object storage bucket with credentials.

## About this task

The `MLflowConfig` resource is namespace-scoped and must be named `mlflow`. It points to an S3 compatible object storage connection that holds the credentials and bucket information for the project.

## Procedure

1.  In your project, add a connection of type **S3 compatible object storage**. Set the resource name of the connection to `mlflow-artifact-connection`. Provide the following connection details:

    -   **Access key**: The S3 access key ID.
    -   **Secret key**: The S3 secret access key.
    -   **Endpoint**: The S3 compatible endpoint URL.
    -   **Region**: The S3 region. Optional if your storage provider does not require it.
    -   **Bucket**: The S3 bucket name.

    If you are using the connections API instead of the dashboard, create a `Secret` with the annotation `opendatahub.io/connection-type-protocol: "s3"` and name it `mlflow-artifact-connection`. Setting an `AWS_DEFAULT_REGION` is optional. The required keys are:

    -   `AWS_ACCESS_KEY_ID`
    -   `AWS_SECRET_ACCESS_KEY`
    -   `AWS_S3_BUCKET`
    -   `AWS_S3_ENDPOINT`
2.  Create an `MLflowConfig` resource named `mlflow` in the same project:

    ```yaml
    apiVersion: mlflow.kubeflow.org/v1
    kind: MLflowConfig
    metadata:
      name: mlflow
    spec:
      artifactRootSecret: mlflow-artifact-connection
      artifactRootPath: mlflow-artifacts
    ```

    `artifactRootSecret` must be `mlflow-artifact-connection`. The Custom Resource Definition \(CRD\) enforces this validation.

    !!! note
        `artifactRootPath` is an optional relative path that the system appends to the bucket root from the secret. For example, if the bucket is `ds-team-bucket` and `artifactRootPath` is `mlflow-artifacts`, the resolved artifact root becomes `s3://ds-team-bucket/mlflow-artifacts`. The path must be relative, must not use backslashes, and must not contain path traversal such as `..`.
