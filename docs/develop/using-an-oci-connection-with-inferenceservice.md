---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use an OCI connection with `InferenceService` custom resource {#using-an-oci-connection-with-inferenceservice-custom-resource}

You can use an OCI-compatible connection type with an `InferenceService` custom resource. In the following procedure, you define the private image registry location for your model by using an OCI connection when deploying a KServe `InferenceService` custom resource.

## Prerequisites

-   You have created an OCI connection Secret in the `project` namespace.
-   You have deployed a KServe Operator in your cluster.

## Procedure

1.  Create a YAML file \(for example, `oci-inferenceservice.yaml`\) that defines the KServe `InferenceService` custom resource.

2.  Specify the OCI connection annotation in the `metadata.annotations` section. Add the `opendatahub.io/connections` annotation and set its value to reference the OCI Secret name, `my-oci-connection`.

3.  Define the model format by configuring the `.spec.predictor.model.modelFormat` field to specify the framework of the model \(for example, `pytorch`\).

    ```bash
    apiVersion: serving.kserve.io/v1beta1
    kind: InferenceService
    metadata:
      name: my-model                   # Name of the service
      namespace: my-project
      annotations:
        opendatahub.io/connections: "my-oci-connection"      # Reference to the OCI Connection Secret
    spec:
      predictor:
        model:
          modelFormat:
            name: pytorch             # Specify the framework format (for example, pytorch)
          # NOTE: The operator webhook creates and injects .spec.predictor.imagePullSecrets
          # for OCI authentication based on the Secret.
    ```

4.  Apply the `InferenceService` custom reource by using the `kubectl apply` command to create the resource.

    ```bash
    kubectl apply -f oci-inferenceservice.yaml
    ```
