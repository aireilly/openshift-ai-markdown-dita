---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use an OCI connection with `LLMInferenceService` custom resource {#using-an-oci-connection-with-llminferenceservice-custom-resource}

You can use an OCI-compatible connection type with the `LLMInferenceService` custom resource. In the following procedure, you define the private image registry location for your Large Language Model \(LLM\) container image by using an OCI connection when deploying a KServe `LLMInferenceService`.

## Prerequisites

-   You have created an OCI connection Secret in the `project` namespace. For more information, see *Creating an OCI connection type using the Connections API*.
-   You have a KServe Operator deployed that supports the `LLMInferenceService` custom resource.

## Procedure

1.  Create a YAML file \(for example, `oci-llm-service.yaml`\) that defines the KServe `LLMInferenceService` custom resource.

2.  Specify the OCI connection annotation in the `metadata.annotations` section. Add the `opendatahub.io/connections` annotation and set its value to reference the OCI Secret name, `my-oci-connection`.

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: my-llm-model                   # Name of the LLM serving instance
      namespace: my-project
      annotations:
        opendatahub.io/connections: "my-oci-connection"      # Reference to the OCI Connection Secret
    spec:
      model:
        # Define the container image path here, if required.
        # NOTE: The operator webhook automatically injects `.spec.template.imagePullSecrets` for OCI authentication based on this connection.
        # The imagePullSecrets field will be set to the connection secret name.
    ```

3.  Apply the `LLMInferenceService` custom resource by using the `kubectl apply` command.

    ```yaml
    kubectl apply -f oci-llm-service.yaml
    ```
