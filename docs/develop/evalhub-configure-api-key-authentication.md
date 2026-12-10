---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure API key authentication for model endpoints {#evalhub-configure-api-key-authentication}

Configure EvalHub to authenticate to a model endpoint by using an API key stored as a Kubernetes Secret.

## Prerequisites

-   You have the model endpoint URL.
-   You have the API key for your model endpoint.

## Procedure

1.  Create a Secret containing your API key in the `model-auth.yaml` file:

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: model-auth
    type: Opaque
    stringData:
      api-key: "<api_key>"
    ```

2.  Apply the Secret to the tenant namespace:

    ```terminal
    $ oc apply -f model-auth.yaml -n <namespace>
    ```

3.  When you submit an evaluation job, include an `auth` field in the `model` object to reference the Secret:

    Example model configuration with API key authentication:

    ```json
    "model": {
      "url": "http://my-model.my-namespace.svc.cluster.local:8080/v1",
      "name": "my-model",
      "auth": {
        "secret_ref": "model-auth"
      }
    }
    ```

    where `secret_ref` specifies the name of the Secret that has the API key. For details, see [Submit an evaluation job](evalhub-submit-an-evaluation-job.md).


## Verification

-   Confirm that the Secret creation succeeded and has the expected `api-key` key:

    ```terminal
    $ oc get secret model-auth -n <namespace> -o jsonpath='{.data}' | jq 'keys'
    ```

    The output should include `<api_key>`.
