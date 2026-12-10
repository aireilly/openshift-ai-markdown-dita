---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set up authentication using a generic token {#setting-up-authentication-using-a-generic-token}

If you plan to use a generic token to communicate with models deployed on the OpenShift AI model serving platform, you can store it inside a secret.

## About this task

The service account provides the identity for the NeMo Guardrails pod to authenticate API requests to generic model serving endpoints, such as internal, external, or third party endpoints.

## Procedure

1.  In the same namespace that you plan to deploy the NeMo Guardrails service, create a secret containing an API token for the service account:

    ```terminal
    $ oc create secret generic api-token-secret --from-literal=token="<your_token>"
    ```
