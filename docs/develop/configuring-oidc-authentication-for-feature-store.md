---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure OpenID Connect authentication for Feature Store {#configuring-oidc-authentication-for-feature-store}

You can configure OpenID Connect \(OIDC\) authentication for Feature Store to achieve a unified authentication experience with your external identity provider.

## Prerequisites

-   You have permission to create Feature Store resources in your namespace.
-   Your cluster has an OIDC identity provider configured. If you are setting up OIDC for the first time, see [Configuring a central authentication service for an external OIDC identity provider](../configure/configuring-oidc-auth-gateway-api.md).

## Procedure

1.  Create a `FeatureStore` custom resource \(CR\) with OIDC authentication enabled.

    When Red Hat OpenShift AI is configured with the centralized Gateway API, the platform automatically provides the OIDC configuration to the Feature Store Operator. You must add the `authz.oidc` section to enable OIDC authentication.

    The following YAML example shows where to add the `authz.oidc` section:

    ```yaml
    apiVersion: feast.dev/v1
    kind: FeatureStore
    metadata:
      name: my-feature-store
      labels:
        feature-store-ui: enabled
    spec:
      feastProject: my_project
      authz:
        oidc: {}
    ```

    !!! note
        If you configure the OIDC identity provider outside the cluster and it is not integrated through the Gateway API, specify the issuer URL.

        The following YAML code shows how to specify the issuer URL:

        ```yaml
        authz:
          oidc:
            issuerUrl: https://keycloak.example.com/realms/my-realm
        ```

2.  Optional: If you need access control by using OIDC client roles, create a `Secret` containing your OIDC client ID and reference it in the `FeatureStore` CR.

    The following YAML code shows how to create a `Secret` with your OIDC client ID:

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: feast-oidc-secret
    stringData:
      client_id: feast-server
    ```

3.  Reference the `Secret` in the CR:

    ```yaml
    spec:
      authz:
        oidc:
          secretRef:
            name: feast-oidc-secret
    ```

4.  Apply the `FeatureStore` custom resource:

    ```terminal
    $ oc apply -f feature-store.yaml
    ```


## Verification

1.  Verify that the `FeatureStore` is ready:

    ```terminal
    $ oc get feast -n <namespace>
    ```

    If the procedure was successful, you will see a ready in the status:

    ```terminal
    NAME               STATUS   AGE
    my-feature-store   Ready    3h1m
    ```

2.  Verify that OIDC authorization is configured by checking the status conditions:

    ```terminal
    $ oc get feast <feast_name> -n <namespace> -o jsonpath='{.status.conditions[?(@.type=="Authorization")]}' | python3 -m json.tool
    ```

    If the procedure was successful, the output shows `"type": "Authorization"` with `"status": "True".`

    ```json
    {
        "lastTransitionTime": "2026-04-30T19:57:44Z",
        "message": "OIDC authorization installation complete",
        "reason": "Ready",
        "status": "True",
        "type": "Authorization"
    }
    ```

3.  Test your authentication by making requests to the Feature Store REST API.

    Get the Feature Store registry REST route:

    ```terminal
    $ FEAST_ROUTE=$(oc get route -n <namespace> -l feast.dev/service-type=registry -o jsonpath='{.items[0].spec.host}')
    ```

    Obtain a valid OIDC token and store it in the `TOKEN` variable:

    ```terminal
    $ TOKEN=$(oc whoami --token)
    ```

    With the valid OIDC token, verify that the request returns a `200` response:

    ```terminal
    $ curl -sk -w "\nHTTP Status: %{http_code}\n" \
      -H "Authorization: Bearer $TOKEN" \
      "https://$FEAST_ROUTE/feature_views/all"
    ```

    With an invalid token, verify that the request returns a `401 Unauthorized` response:

    ```terminal
    $ curl -sk -w "\nHTTP Status: %{http_code}\n" \
      -H "Authorization: Bearer invalid-token" \
      "https://$FEAST_ROUTE/feature_views/all"
    ```
