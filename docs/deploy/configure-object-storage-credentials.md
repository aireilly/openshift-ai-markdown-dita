---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure object storage credentials {#proc_configure_storage_credentials}

Create a storage secret and ServiceAccount to allow confidential model serving to access encrypted model artifacts in S3-compatible object storage.

## Prerequisites

-   Your encrypted model artifacts are stored in S3-compatible object storage \(AWS S3, MinIO, etc.\).
-   You have access credentials \(access key ID and secret access key\) for the object storage.
-   You have created a project namespace for your confidential model deployment.

## About this task

KServe requires object storage credentials to download model artifacts during deployment. For confidential model serving, these credentials must be properly configured as a Kubernetes secret and bound to a ServiceAccount.

!!! important
    The credential configuration method differs between `InferenceService` and `LLMInferenceService` resources in Red Hat OpenShift AI 3.6.

## Procedure

1.  Create a storage secret with your S3 credentials.

    ```
    oc create secret generic model-storage-secret \
      --from-literal=AWS_ACCESS_KEY_ID=your-access-key \
      --from-literal=AWS_SECRET_ACCESS_KEY=your-secret-key \
      -n your-namespace
    ```

    For MinIO or other S3-compatible storage, also specify the endpoint:

    ```
    oc create secret generic model-storage-secret \
      --from-literal=AWS_ACCESS_KEY_ID=your-access-key \
      --from-literal=AWS_SECRET_ACCESS_KEY=your-secret-key \
      --from-literal=AWS_S3_ENDPOINT=https://minio.example.com \
      --from-literal=AWS_DEFAULT_REGION=us-east-1 \
      -n your-namespace
    ```

2.  For `InferenceService` resources, create a ServiceAccount and bind the storage secret.

    1.  Create a ServiceAccount.

        ```
        oc create serviceaccount sa-model-storage -n your-namespace
        ```

    2.  Annotate the ServiceAccount with the storage secret.

        ```
        oc annotate serviceaccount sa-model-storage \
          serving.kserve.io/s3-secret=model-storage-secret \
          -n your-namespace
        ```

    3.  Reference the ServiceAccount in your `InferenceService`.

        ```
        spec:
          predictor:
            serviceAccountName: sa-model-storage
            model:
              storageUri: s3://bucket/path/
        ```

3.  For `LLMInferenceService` resources, use the storage secret annotation directly.

    ```
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: my-model
      annotations:
        serving.kserve.io/storageSecretName: model-storage-secret
    spec:
      model:
        uri: s3://bucket/path/
    ```

    The `serving.kserve.io/storageSecretName` annotation specifies which secret contains the S3 credentials.

    !!! note
        In Red Hat OpenShift AI 3.6, `LLMInferenceService` uses the annotation method, while `InferenceService` uses ServiceAccount binding. Both methods work, but the annotation is simpler for LLM deployments.

4.  Verify that the secret is correctly configured.

    ```
    oc get secret model-storage-secret -n your-namespace
    oc describe secret model-storage-secret -n your-namespace
    ```

    The secret should contain the required S3 credential keys.


## Verification

Storage credentials are now configured for confidential model serving. The KServe storage initializer will use these credentials to download encrypted model artifacts from S3-compatible object storage.

## Next steps

**Security considerations:**

-   Store the secret access key securely and rotate it regularly according to your security policies.
-   Use IAM roles or workload identity where supported to avoid storing long-lived credentials.
-   Restrict secret access using RBAC to only the ServiceAccounts that require it.
