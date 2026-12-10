---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use a URI connection with `InferenceService` custom resource {#using-a-uri-connection-with-inferenceservice-custom-resource}

You can use a URI-compatible connection type with an `InferenceService` custom resource. In the following procedure, you reference a pre-configured URI connection to define the storage location for your model when deploying a KServe `InferenceService`.

## Prerequisites

-   You have created a URI Connection Secret in the `project` namespace. For more information, see *Creating a URI connection type using the Connections API*.
-   You have deployed a KServe Operator in your cluster.
-   Your model file is accessible at the URI specified in the Secret.

## Procedure

1.  Create a YAML file \(for example, `uri-inferenceservice.yaml`\) that defines the KServe `InferenceService` custom resource.

2.  Specify the URI connection annotation in the `metadata.annotations section`. Add the `opendatahub.io/connections` annotation and set its value to reference the URI Secret name, `my-uri-connection`.

    ```bash
    apiVersion: serving.kserve.io/v1beta1
    kind: InferenceService
    metadata:
      name: my-model                   # Name of the service
      namespace: my-project
      annotations:
        opendatahub.io/connections: "my-uri-connection"      # Reference to the URI Connection Secret
    spec:
      predictor:
        model:
          modelFormat:
            name: sklearn             # Specify the framework format (for example, sklearn, tensorflow)
          # NOTE: The storageUri will be automatically generated and injected here
          # by the operator using the URI value from the Secret.
          # Example: .spec.predictor.model.storageUri: https://example.com/models/my-model.tar.gz
    ```

3.  Apply the `InferenceService` custom resource by using the `kubectl apply` command.

    ```bash
    kubectl apply -f uri-inferenceservice.yaml
    ```
