---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage API keys using the Models-as-a-Service API {#manage-api-keys-using-api}

In Red Hat OpenShift AI, administrators and users can create, list, and revoke API keys by using the Models-as-a-Service \(MaaS\) API with `curl` commands. Administrators can manage API keys for all users, while users can manage their own API keys.

## Prerequisites

-   You have deployed Models-as-a-Service \(MaaS\) on your OpenShift cluster. For more information, see [Prerequisites for MaaS](maas-prerequisites.md).
-   You have access to OpenShift CLI \(`oc`\).
-   You have published at least one model to MaaS.
-   You have at least one subscription configured.
-   You have an authorization policy that grants users or groups access to model endpoints.

## Procedure

1.  Obtain the MaaS gateway URL:

    ```terminal
    $ oc get gateway maas-default-gateway -n openshift-ingress -o jsonpath='{.status.addresses[0].value}'
    ```

2.  Obtain an authentication token:

    For OpenShift users
    :   ```terminal
$ oc whoami -t
```

    For external OIDC users
    :   ```terminal
$ curl -X POST "<oidc_token_endpoint>" \
  -d "client_id=<client_id>" \
  -d "client_secret=<client_secret>" \
  -d "grant_type=client_credentials"
```

3.  List the available subscriptions:

    ```terminal
    $ curl -X GET https://<maas_gateway_url>/maas-api/v1/subscriptions \
      -H "Authorization: Bearer <auth_token>"
    ```

    Note the subscription name you want to associate with the API key. Administrators can view all subscriptions, while regular users can view only subscriptions associated with their user or group.

4.  To create an API key, send a POST request to the API keys endpoint:

    ```terminal
    $ curl -X POST https://<maas_gateway_url>/maas-api/v1/api-keys \
      -H "Authorization: Bearer <auth_token>" \
      -H "Content-Type: application/json" \
      -d '{
        "name": "<key_name>",
        "subscription": "<subscription_name>",
        "expiresInDays": <days>
      }'
    ```

    where:

    `<maas_gateway_url>`
    :   Specifies your MaaS gateway URL.

    `<auth_token>`
    :   Specifies the authentication token obtained in step 2.

    `<key_name>`
    :   Specifies a descriptive name for the API key.

    `<subscription_name>`
    :   Specifies the subscription name that scopes the key’s access.

    `<days>`
    :   Specifies the number of days until the key expires. The maximum expiration period is configured in the `MaasTenantConfig` custom resource. If not set, the default maximum is 90 days.

    !!! important
        The plain text key is returned only in this response and cannot be retrieved later. Save the key in a secrets manager or other secure storage before sending further requests.

5.  To list API keys, send a GET request to the API keys endpoint:

    ```terminal
    $ curl -X GET https://<maas_gateway_url>/maas-api/v1/api-keys \
      -H "Authorization: Bearer <auth_token>"
    ```

    The API returns a list of API keys with their names, subscription associations, creation dates, and expiration dates.

6.  To revoke an API key, send a DELETE request to the API key endpoint:

    ```terminal
    $ curl -X DELETE https://<maas_gateway_url>/maas-api/v1/api-keys/<key_id> \
      -H "Authorization: Bearer <auth_token>"
    ```

    where:

    `<key_id>`
    :   Specifies the ID of the API key to revoke. You can obtain the key ID from the list API keys response.

    !!! important
        API keys are scoped to subscriptions. If a subscription is deleted, all API keys created for that subscription are invalidated.


## Verification

-   Verify that the API key appears in the list of keys:

    ```terminal
    $ curl -X GET https://<maas_gateway_url>/maas-api/v1/api-keys \
      -H "Authorization: Bearer <auth_token>"
    ```

-   Test the API key by making a request to list available models:

    ```terminal
    $ curl -H "Authorization: Bearer <api_key>" \
      https://<maas_gateway_url>/maas-api/v1/models
    ```


## Additional resources

-   [Models-as-a-Service API endpoints reference](maas-api-endpoints-reference.md)
