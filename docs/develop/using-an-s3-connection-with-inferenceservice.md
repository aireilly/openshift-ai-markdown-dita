---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use an Amazon S3 connection with `InferenceService` custom resource {#using-an-amazon-s3-connection-with-inferenceservice-custom-resource}

You can use an Amazon S3-compatible connection type with an `InferenceService` custom resource. In the following procedure, you define the storage location for your model when deploying a KServe `InferenceService` custom resource.

## Prerequisites

-   You have created an S3 connection Secret in the `project` namespace.
-   You have deployed a KServe Operator in your cluster.
-   Your model files are stored in the designated S3 bucket.

## Procedure

1.  Create a YAML file \(for example, `inferenceservice.yaml`\) that defines the KServe `InferenceService` custom resource. This resource defines how your model is served.

2.  Specify the connection and path annotations in the `metadata.annotations` section.

    ```bash
    apiVersion: serving.kserve.io/v1beta1
    kind: InferenceService
    metadata:
      name: my-model                   # Name of the service
      namespace: my-project
      annotations:
        opendatahub.io/connections: "my-s3-connection"    ①
        opendatahub.io/connection-path: "my-bucket-path"  ②
    spec:
      predictor:
        model:
          modelFormat:
            name: pytorch             # Specify the framework format (for example, pytorch, tensorflow)
          # NOTE: The storageUri will be automatically generated and injected here
          # by the operator (for example, storageUri: s3://my-bucket/my-bucket-path)
    ```

    ①
    :   In the `opendatahub.io/connections` field, reference the name of your S3 connection Secret.

    ②
    :   In the `opendatahub.io/connection-path` field, reference the folder path within the S3 bucket. This optional but highly recommended annotation specifies the path within the S3 bucket where your model files are located.
