---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an OCI-compatible connection type using the connections API {#creating-oci-compatible-connection-type-api}

In OpenShift AI, you can create an OCI-compatible connection type by using the connections API. In the following procedure, you define a Kubernetes Secret for storing credentials to an OCI-compatible container registry \(like Quay.io or a private registry\). This allows applications to authenticate and pull container images.

## Prerequisites

-   You have access to a Kubernetes cluster with permissions to create Secrets.
-   You have access to the Registry URL with the organization \(for example, [http://quay.io/my-org](http://quay.io/my-org)\).
-   You have the username and password or token for the container registry.
-   You have installed a tool for Base64 encoding \(for example, base64 command-line utility\).

## Procedure

1.  Prepare the authentication data by using Base64 to encode the `username:password` string, the `.dockerconfigjson` content, and the `OCI_HOST` URL.

    1.  Encode credentials by combining `username:password` and encode it to get the value for the `auth` field in the JSON structure.

        ```bash
        echo -n 'myusername:mypassword' | base64
        # Result: <base64-encoded-username:password>
        ```

    2.  Generate and encode `.dockerconfigjson` by creating the JSON structure and encoding the entire string with Base64.

        ```bash
        {
          "auths": {
            "quay.io": {
              "auth": "<base64-encoded-username:password>"
            }
          }
        }
        # The encoded result is: <base64-encoded-docker-config>
        ```

    3.  Encode the full registry URL including the organization.

        ```bash
        echo -n 'http://quay.io/my-org' | base64
        # The encoded result is: <base64-encoded-registry-url>
        ```

2.  Create a YAML file \(for example, oci-connection.yaml\) that defines a Kubernetes Secret of type `kubernetes.io/dockerconfigjson`. Use the encoded strings from the previous step in the `data` section.

    ```bash
    apiVersion: v1
    kind: Secret
    metadata:
      name: <connection-name>
      namespace: <your-namespace>
      annotations:
        opendatahub.io/connection-type-protocol: "oci" # Protocol identifier
    type: kubernetes.io/dockerconfigjson
    data:
      # Required Field: Base64-encoded Docker config JSON
      .dockerconfigjson: <base64-encoded-docker-config>
    
      # Required Field: Base64-encoded registry host URL with organization
      OCI_HOST: <base64-encoded-registry-url>
    ```

3.  Apply the secret to the cluster by using the `kubectl apply` command to create the Secret.

    ```yaml
    kubectl apply -f oci-connection.yaml
    ```
