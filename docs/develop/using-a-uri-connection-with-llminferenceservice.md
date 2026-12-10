---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use a URI connection with `LLMInferenceService` custom resource {#using-a-uri-connection-with-llminferenceservice-custom-resource}

You can use a URI-compatible connection type with the `LLMInferenceService` custom resource. In the following procedure, you reference a pre-configured URI connection to define the storage location for your large language model \(LLM\) when deploying a KServe `LLMInferenceService`.

## Prerequisites

-   You have created a URI connection Secret in the `project` namespace.
-   You have deployed a KServe Operator that supports the `LLMInferenceService` custom resource.
-   Your LLM model files are accessible at the URI specified in the Secret.

## Procedure

1.  Create a YAML file \(for example, `uri-llm-service.yaml`\) that defines the KServe `LLMInferenceService` custom resource.

2.  Specify the URI connection annotation in the `metadata.annotations` section. Add the `opendatahub.io/connections` annotation and set its value to reference the URI Secret name, `my-uri-connection`.

    ```bash
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: my-llm-model                   # Name of the LLM serving instance
      namespace: my-project
      annotations:
        opendatahub.io/connections: "my-uri-connection"      # Reference to the URI Connection Secret
    spec:
      model:
        # NOTE: The .spec.model.uri field is automatically generated and injected here
        # by the operator using the URI value from the Secret.
        # Example: .spec.model.uri: https://example.com/models/llm-model
    ```

3.  Apply the `LLMInferenceService` custom resource by using the `kubectl apply` command.

    ```bash
    kubectl apply -f uri-llm-service.yaml
    ```
