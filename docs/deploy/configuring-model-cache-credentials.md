---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure model cache download credentials {#configuring-model-cache-credentials}

You can configure credentials that model cache download jobs use to access model artifacts from Hugging Face Hub or S3-compatible object storage. Model Cache uses the `KServe` credential injection mechanism to provide credentials to download jobs. You create a `storage-config` secret in the `kserve-localmodel-jobs` namespace, then reference the secret key in the cache resource’s `spec.storage.key` field, or you configure a service account and reference it in the cache resource’s `spec.serviceAccountName` field.

## Prerequisites

-   You have cluster administrator privileges or permissions to create secrets in the `kserve-localmodel-jobs` namespace.
-   You have enabled model caching in the `DataScienceCluster` CR.
-   You have a Hugging Face Hub access token or S3-compatible storage credentials.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

-   To configure credentials for Hugging Face Hub, create a `storage-config` secret with a JSON-encoded entry for your Hugging Face token:

    ```terminal
    $ oc create secret generic storage-config \
      -n kserve-localmodel-jobs \
      --from-literal=<storage_key>='{"type":"HuggingFace","token":"<your_huggingface_token>"}'
    ```

    In the preceding command, set the following values.

    `<storage_key>`
    :   Specifies a key name for this credential entry, for example, `hf-secret`. You reference this key in the `spec.storage.key` field of the `LocalModelCache` or `LocalModelNamespaceCache` resource.

    `<your_huggingface_token>`
    :   Specifies your Hugging Face Hub access token.

-   To configure credentials for S3-compatible object storage, create a `storage-config` secret with a JSON-encoded entry for your S3 credentials:

    ```terminal
    $ oc create secret generic storage-config \
      -n kserve-localmodel-jobs \
      --from-literal=<storage_key>='{"type":"s3","access_key_id":"<access_key>","secret_access_key":"<secret_key>","endpoint_url":"<endpoint_url>","region":"<region>"}'
    ```

    In the preceding command, set the following values.

    `<storage_key>`
    :   Specifies a key name for this credential entry, for example, `s3-secret`. You reference this key in the `spec.storage.key` field of the `LocalModelCache` or `LocalModelNamespaceCache` resource.

    `<access_key>`
    :   Specifies the access key ID for your S3-compatible storage.

    `<secret_key>`
    :   Specifies the secret access key for your S3-compatible storage.

    `<endpoint_url>`
    :   Specifies the endpoint URL for your S3-compatible storage, for example, [`https://s3.amazonaws.com`](https://s3.amazonaws.com).

    `<region>`
    :   Specifies the region for your S3-compatible storage, for example, `us-east-1`.

    !!! important
        The download job only uses credentials when the `LocalModelCache` or `LocalModelNamespaceCache` resource specifies a `spec.storage.key` or `spec.serviceAccountName` field. Without one of these fields in the cache resource, the download job runs without credentials.


## Verification

-   Verify that the `storage-config` secret exists in the `kserve-localmodel-jobs` namespace:

    ```terminal
    $ oc get secret storage-config -n kserve-localmodel-jobs
    ```

    The output shows the `storage-config` secret.
