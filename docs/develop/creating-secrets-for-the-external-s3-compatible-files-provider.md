---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create secrets for the external S3-compatible files provider {#creating-secrets-for-the-external-s3-files-provider}

To authenticate OGX to an external S3-compatible object storage service by using access keys, create a Kubernetes secret that contains the credentials.

## Prerequisites

-   You have access to the project where your OGX resources are deployed.
-   You have the access key ID and secret access key for your S3-compatible storage backend, or you have configured an IAM role for the OGX service account.

## About this task

If you intend to use IAM roles for service accounts \(IRSA\) or another short-lived credential mechanism, you can skip this procedure and configure the role binding for your OGX service account instead.

## Procedure

1.  Log in to your OpenShift cluster from the CLI:

    ```terminal
    $ oc login --token=<token> --server=<openshift_cluster_url>
    ```

2.  Create a secret that contains the S3 credentials:

    ```terminal
    $ oc create secret generic s3-files-credentials \
      --from-literal=AWS_ACCESS_KEY_ID=<access_key_id> \
      --from-literal=AWS_SECRET_ACCESS_KEY=<secret_access_key> \
      -n <project>
    ```

    In the previous command, replace `<access_key_id>` with the access key ID for your S3-compatible storage backend. Replace `<secret_access_key>` with the secret access key for your S3-compatible storage backend. Replace `<project>` with the name of the project where the `OGXServer` resource is deployed.


## Verification

-   The S3 credentials secret exists in the project. You can confirm this by running the following command:

    ```terminal
    $ oc get secret s3-files-credentials -n <project>
    ```
