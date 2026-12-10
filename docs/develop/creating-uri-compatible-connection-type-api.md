---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a URI-compatible connection type using the connections API {#creating-uri-compatible-connection-type-api}

In OpenShift AI, you can create a URI-compatible connection type by using the connections API. In the following procedure, you define a Kubernetes Secret resource that holds a simple URI for connecting to an external resource, such as a model file hosted on an HTTP server or Hugging Face.

## Prerequisites

-   You have access to a Kubernetes cluster where you have permissions to create Secrets.
-   You have access to the full HTTP/HTTPS URL or Hugging Face URI \(`hf://`\) for the target resource.

## Procedure

1.  Create a YAML file \(for example, `uri-connection.yaml`\) that defines a Kubernetes `Secret` of type `Opaque`. This secret will contain the URI in the `stringData` section.

    ```bash
    apiVersion: v1
    kind: Secret
    metadata:
      name: <connection-name>
      namespace: <your-namespace>
      annotations:
        opendatahub.io/connection-type-protocol: "uri"
    type: Opaque
    stringData:
      URI: "<uniform-resource-identifier>" # The full URI/URL of the external resource
    ```

    1.  In the example YAML, replace the required URI field by populating the placeholder value in the `stringData` section to include complete URL to the resource. This can be an HTTP/HTTPS link, or a Hugging Face URI.

        !!! note
            The `opendatahub.io/connection-type-protocol: uri` annotation is used by certain operators to identify the purpose of the Kubernetes Secret.

2.  Apply the Secret to the cluster by using the `kubectl apply` command to create the Secret in your Kubernetes cluster.

    ```bash
    kubectl apply -f uri-connection.yaml
    ```
