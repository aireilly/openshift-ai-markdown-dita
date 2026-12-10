---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the external S3-compatible provider for the /v1/files endpoint {#configuring-external-s3-provider-for-files-endpoint}

To use external S3-compatible object storage as the backend for the OGX `/v1/files` endpoint, update your `OGXServer` custom resource \(CR\) to enable the `remote::s3` provider and supply the required configuration through environment variables.

## Prerequisites

-   You have deployed a OGX server and configured a PostgreSQL database for OGX metadata storage. For more information, see [Deploying a OGXServer instance](deploying-a-ogxserver-instance.md). Metadata for the `remote::s3` provider is stored in this same PostgreSQL instance automatically.
-   You have created a secret that contains your S3 credentials. For more information, see [Creating secrets for the external S3-compatible files provider](creating-secrets-for-the-external-s3-compatible-files-provider.md).
-   If your S3 endpoint uses a TLS certificate signed by a private certificate authority \(CA\), you have configured the OGX server to trust that CA. For more information, see [Configuring a CA bundle for OGX](../secure/configuring-a-ca-bundle-for-ogx.md).
-   You have the S3 configuration details including: the external S3 endpoint URL, the bucket name, and the region value.
-   The S3 bucket exists. Bucket creation is the responsibility of a storage administrator. For development environments where automatic bucket creation is acceptable, see the optional `S3_AUTO_CREATE_BUCKET` field in the configuration example.
-   You have permission to edit custom resources in your project.

!!! note
    For production deployments, Red Hat recommends authenticating to AWS S3 by using IAM roles for service accounts \(IRSA\) rather than static access keys. When you use an IAM role, omit the `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` environment variables, and bind the IAM role to the service account used by the OGX pod.

!!! note
    The `remote::s3` provider reads the same `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` environment variables as the `remote::bedrock` inference provider. If you have configured both providers and require different credentials for each, use IAM roles for service accounts or a non-AWS S3-compatible backend.

## Procedure

1.  Log in to the OpenShift AI web console as a cluster administrator.

2.  From the **Project** list, select the project that contains your `OGXServer` CR.

3.  Update your `OGXServer` CR to enable the `remote::s3` files provider and reference the secret that you created.

    1.  Click **Home** → **Search**.

    2.  From the **Resources** list, search for `OGXServer` and select it. The cluster also exposes a `OGXOperator` resource, which is an internal OpenShift AI resource that is managed by the Red Hat OpenShift AI Operator. Do not select `OGXOperator`.

    3.  From the list of `OGXServer` instances, click the name of the instance that you want to update.

    4.  Click the **YAML** tab.

    5.  Update the resource to include the following fields, and then click **Save**:

        ```yaml
        apiVersion: ogx.io/v1beta1
        kind: OGXServer
        metadata:
          name: my-ogx
          namespace: my-ogx-namespace
        spec:
          server:
            containerSpec:
              env:
                - name: ENABLE_S3
                  value: "true"
                - name: S3_BUCKET_NAME
                  value: "<bucket_name>"
                - name: AWS_DEFAULT_REGION
                  value: "<region>"
                - name: S3_ENDPOINT_URL
                  value: "<s3_endpoint_url>"
                - name: S3_AUTO_CREATE_BUCKET
                  value: "false"
                - name: AWS_ACCESS_KEY_ID
                  valueFrom:
                    secretKeyRef:
                      name: s3-files-credentials
                      key: AWS_ACCESS_KEY_ID
                - name: AWS_SECRET_ACCESS_KEY
                  valueFrom:
                    secretKeyRef:
                      name: s3-files-credentials
                      key: AWS_SECRET_ACCESS_KEY
            name: ogx
            port: 8321
          distribution:
            name: rh-dev
        ```

        -   `ENABLE_S3` enables the `remote::s3` files provider.
        -   `S3_BUCKET_NAME` specifies the name of the S3 bucket where files are stored. S3 bucket names must be globally unique.
        -   `AWS_DEFAULT_REGION` specifies the region for the S3 bucket, for example, `us-east-1`. For non-AWS backends, set this value to match the region configuration of your backend, if it requires one. The default of `us-east-1` is appropriate for many S3-compatible backends, including MinIO.
        -   `S3_ENDPOINT_URL` optionally specifies the S3 endpoint URL for S3-compatible backends other than AWS S3. Omit this field when using AWS S3. Set this field for MinIO, Ceph Object Gateway, OCI Object Storage, or other S3-compatible backends.
        -   `S3_AUTO_CREATE_BUCKET` optionally allows the provider to create the bucket when it does not exist. This option requires the `s3:CreateBucket` IAM permission. Leave it unset or set it to `"false"` in production environments.
        -   `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` specify the S3 credentials from the secret that you created. Omit these variables if the OGX service account uses an IAM role.

## Verification

-   The OGX pod restarts and reaches the `Running` state.
-   The pod logs show the resolved OGX configuration containing a Files provider entry with `provider_id: s3` and `provider_type: remote::s3`. You can also confirm provider registration by sending a `GET` request to the `/v1/providers` endpoint of the OGX API and verifying that an entry with `"api": "files"` and `"provider_id": "s3"` appears in the response.
-   If the configured bucket does not exist and `S3_AUTO_CREATE_BUCKET` is set to `false`, the OGX pod enters `CrashLoopBackOff`. The pod logs include the following error: `RuntimeError: S3 bucket '<bucket_name>' does not exist. Either create the bucket manually or set 'auto_create_bucket: true' in your configuration.`
-   File operations against the `/v1/files` endpoint complete successfully, confirming that OGX can communicate with the S3-compatible backend. For more information, see [Using the /v1/files endpoint with external S3-compatible storage](using-the-v1-files-endpoint-with-external-s3-compatible-storage.md).
