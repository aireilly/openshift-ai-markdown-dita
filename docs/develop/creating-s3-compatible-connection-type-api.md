---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an Amazon S3-compatible connection type using the connections API {#creating-s3-compatible-connection-type-api}

In OpenShift AI, you can create an Amazon S3-compatible connection type by using the connections API. In the following procedure, you define a Kubernetes Secret resource that holds the necessary credentials and configuration for an S3-compatible connection.

## Prerequisites

-   You have access to a Kubernetes cluster where you have permissions to create Secrets.
-   You have the following details for your S3 storage: the S3 endpoint URL, bucket name, Access Key ID, and Secret Access Key.

## Procedure

1.  Create a YAML file \(for example, `s3-connection.yaml`\) that defines a Kubernetes `Secret` of type Opaque. This secret will contain the S3 connection parameters in the `stringData` section.

    ```bash
    kind: Secret
    metadata:
      name: <connection-name> # Choose a descriptive name for your connection
      namespace: <your-namespace> # Specify the namespace where the connection is needed
      annotations:
        opendatahub.io/connection-type-protocol: "s3"
    type: Opaque
    stringData:
      # --- REQUIRED FIELDS ---
      AWS_S3_ENDPOINT: "<s3-endpoint-url>" ①
      AWS_S3_BUCKET: "<bucket-name>" ②
      AWS_ACCESS_KEY_ID: "<access-key-id>" ③
      AWS_SECRET_ACCESS_KEY: "<secret-access-key>" ④
      # -----------------------
    
      # --- OPTIONAL FIELDS (Example) ---
      # AWS_DEFAULT_REGION: "us-east-1" ⑤
    ```

    1.  In the example YAML, replace the required fields by populating the placeholder values in the `stringData` section with your actual S3 connection details:

        ①
        :   S3 endpoint URL: The full URL for your S3 compatible endpoint.

        ②
        :   Mandatory bucket name: The exact name of the S3 bucket you intend to connect to.

        ③
        :   Access key ID: Your S3 account access key ID.

        ④
        :   Secret access key: Your S3 account secret access key.

        ⑤
        :   Optional region field: If your S3 provider requires a specific region or if you are using AWS, you may include this optional field.

            !!! important
                Configure credentials to access only the S3 resources for this project. Sharing AWS credentials between projects can lead to compromised credentials and unauthorized access to data. Configure IAM policies that grant only the minimum permissions required for the specific S3 bucket.

            !!! note
                The `` opendatahub.io/connection-type-protocol: `s3` `` annotation is required by applications to recognize this Secret as an S3 connection.

2.  Apply the Secret to the cluster by using the `kubectl apply` command to create the Secret in your Kubernetes cluster.

    ```bash
    kubectl apply -f s3-connection.yaml
    ```
