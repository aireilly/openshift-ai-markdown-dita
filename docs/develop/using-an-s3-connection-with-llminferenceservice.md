---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use an Amazon S3 connection with `LLMInferenceService` custom resource {#using-an-amazon-s3-connection-with-llminferenceservice-custom-resource}

You can use an Amazon S3-compatible connection type with the `LLMInferenceService` custom resource. In the following procedure, you define the storage location for your large language model \(LLM\) when deploying a KServe `LLMInferenceService` by using an S3 connection.

## Prerequisites

-   You have created an S3 connection Secret in the `project` namespace.
-   You have deployed a KServe Operator that supports the `LLMInferenceService` custom resource.
-   Your LLM model files are stored in the designated S3 bucket at a specific path.

## Procedure

1.  Create a YAML file \(for example, `llm-service.yaml`\) that defines the KServe `LLMInferenceService` custom resource. This resource is specialized for serving large language models.

2.  Specify the connection and path annotations in the `metadata.annotations` section to link the service to your S3 storage.

    ```bash
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: my-llm-model                   # Name of the LLM serving instance
      namespace: my-project
      annotations:
        opendatahub.io/connections: "my-s3-connection"      ①
        opendatahub.io/connection-path: "my-bucket-path"    ②
    spec:
      model:
        # NOTE: The .spec.model.uri field is automatically injected by the operator
        # based on the connection and path annotations above.
    
        # Example of the injected field: .spec.model.uri: s3://my-bucket/my-bucket-path
    ```

    ①
    :   In the `opendatahub.io/connections` field, reference the name of your S3 connection Secret. For example, `my-s3-connection`.

    ②
    :   In the `opendatahub.io/connection-path` field, specify the path within the S3 bucket where your LLM model files are stored. For example, `my-bucket-path`.
