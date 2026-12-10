---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshooting reference: The central authentication service {#troubleshooting-common-problems-gateway-api}

If you are experiencing errors in Red Hat OpenShift AI relating to central authentication service configuration, read this section to understand what could be causing the problem, and how to resolve the problem.

If the problem is not documented here or in the release notes, contact Red Hat Support.

## Token duration error when creating a service account token {#_token_duration_error_when_creating_a_service_account_token .section}

**Problem**

When attempting to generate a service account token for Gateway authentication, the command fails with the following error: `"may not specify a duration less than 10 minutes"`.

**Diagnosis**

Kubernetes security policies enforce a minimum 10 minute expiration time for tokens. If the `--duration` flag is set to a value lower than 10 minutes, the request is rejected by the API server.

**Resolution**

Update the command to specify a duration of at least 10 minutes. For example:

```bash
$ oc create token my-app-sa -n <your-namespace> --duration=10m
```

## HTTP 401 Unauthorized error during Gateway access {#_http_401_unauthorized_error_during_gateway_access .section}

**Problem**

The Gateway fails to authenticate the provided bearer token. Requests to the Gateway URL return an `HTTP 401 Unauthorized` error.

**Diagnosis**

This error indicates that the token is technically invalid. Common causes include:

-   The token may have expired \(surpassing the specified `--duration`\).
-   The `kube-auth-proxy` may not have the `TokenReview` permissions needed to communicate with the Kubernetes API to validate the token.

**Resolution**

1.  Generate a new token using `oc create token` with a valid duration.
2.  Ensure the token is passed correctly in the header as `"Authorization: Bearer ${TOKEN}"`.
3.  Check the `kube-auth-proxy` logs in the `openshift-ingress` namespace for connection errors to the API server.

## The `GatewayConfig` status shows as not ready {#_the_gatewayconfig_status_shows_as_not_ready .section}

**Problem**

While setting up the OIDC, the `GatewayConfig` status shows as not ready. You see error messages about missing OIDC configuration and the `GatewayConfig` resource shows its status as `Ready: False`.

**Diagnosis**

1.  Check `GatewayConfig` status by running the following command.

    ```bash
    $ oc get gatewayconfig default-gateway -o yaml
    ```

2.  Check for specific error messages by running the following command.

    ```bash
    $ oc describe gatewayconfig default-gateway
    ```

    The expected output confirms that the GatewayConfig resource is successfully provisioned by showing the OIDC configuration details under `Spec.Oidc` and displaying both the `Ready` and `ProvisioningSucceeded` status conditions with a `True` status.

3.  Verify that the OIDC configuration is correct by running the following command.

    ```bash
    $ oc get gatewayconfig default-gateway -o jsonpath='{.spec.oidc}'
    ```

    Expected output shows the following example:

    ```bash
    {"clientID":"your-client-id","clientSecretRef":{"key":"clientSecret","name":"keycloak-client-secret"},"issuerURL":"https://keycloak.example.com/realms/your-realm"}
    ```


**Resolution**

1.  Verify the OIDC secret exists and is correct by running the following command.

    ```bash
    $ oc get secret keycloak-client-secret -n openshift-ingress
    ```

2.  Check OIDC issuer URL accessibility by running the following command.

    ```bash
    curl -I https://your-keycloak-domain/realms/your-realm/.well-known/openid-configuration
    ```

    The expected output confirms the OIDC issuer URL is accessible by returning the HTTP status code `HTTP/2 200` and the correct `content-type: application/json header`.

3.  Ensure that the client Secret is correct.

## Authentication proxy fails to start {#_authentication_proxy_fails_to_start .section}

**Problem**

The authentication proxy component fails to start after deploying `kube-auth-proxy`. The associated Pods are in a failing state, showing statuses such as `CrashLoopBackOff` or `Pending`, and the `kube-auth-proxy` Deployment is not ready.

**Diagnosis**

1.  Check the `kube-auth-proxy` deployment status by running the following command.

    ```bash
    $ oc get deployment kube-auth-proxy -n openshift-ingress
    ```

    The expected output confirms that the deployment is successfully provisioned, showing `1/1` under the `READY` column.

2.  Check the Pod logs by running the following command.

    ```bash
    $ oc logs -l app=kube-auth-proxy -n openshift-ingress
    ```

    The expected output confirms that the OAuth2 Proxy is configured and starting on the specified ports.

    ```bash
    # Expected output
    time="2024-01-15T10:30:00Z" level=info msg="OAuth2 Proxy configured"
    time="2024-01-15T10:30:00Z" level=info msg="OAuth2 Proxy starting on :4180"
    time="2024-01-15T10:30:00Z" level=info msg="OAuth2 Proxy starting on :8443"
    ```

3.  Check the Pod events for errors by running the following command.

    ```bash
    $ oc describe pod -l app=kube-auth-proxy -n openshift-ingress
    ```

    The expected output should look like the following example.

    ```bash
    # Expected output
    Name:          kube-auth-proxy-7d4f8b9c6-xyz12
    Namespace:     openshift-ingress
    Status:        Running
    Containers:
      kube-auth-proxy:
        State:          Running
        Ready:          True
        Restart Count:  0
    Events:
      Type    Reason       Age   From                 Message
      ----    ------       ----  ----                 -------
      Normal  Scheduled    5m    default-scheduler    Successfully assigned openshift-ingress/kube-auth-proxy-7d4f8b9c6-xyz12 to worker-node-1
    ```


**Resolution**

1.  Verify that the authentication secret contains the correct client secret by running the following command.

    ```bash
    $ oc get secret kube-auth-proxy-creds -n openshift-ingress -o yaml
    ```

    The expected output should contain the keys `OAUTH2_PROXY_CLIENT_SECRET`, `OAUTH2_PROXY_COOKIE_SECRET`, and `OAUTH2_PROXY_CLIENT_ID`.

2.  Check if the OIDC issuer URL is accessible from the cluster by running the following command.

    ```bash
    curl -I https://your-keycloak-domain/realms/your-realm/.well-known/openid-configuration
    ```

    The expected output should return the HTTP status code `HTTP/2 200`.

3.  Ensure that the client ID exists in your OIDC provider.

## The Gateway is inaccessible {#_the_gateway_is_inaccessible .section}

**Problem**

After configuring OIDC, you cannot access the Gateway URL: [https://data-science-gateway.$CLUSTER\_DOMAIN](https://data-science-gateway.$CLUSTER_DOMAIN). Attempts to access the URL return 502 \(Bad Gateway\) or 503 \(Service Unavailable\) errors, indicating a networking failure that prevents external access or traffic routing to the service endpoint.

**Diagnosis**

1.  Check the Gateway status of `data-science-gateway` by running the following command.

    ```bash
    $ oc get gateway data-science-gateway -n openshift-ingress
    ```

    The expected output shows `PROGRAMMED` column as `True`, and a valid address is listed under the `ADDRESS` column.

2.  Check the `HTTPRoute` status by running the following command.

    ```bash
    $ oc get httproute -n openshift-ingress
    ```

    The expected output shows that the `oauth-callback-route` is present.

3.  Check the `EnvoyFilter` by running the following command.

    ```bash
    $ oc get envoyfilter -n openshift-ingress
    ```

    The expected output shows that the `authn-filter` is present.

4.  Check the `kube-auth-proxy` Service by running the following command.

    ```bash
    $ oc get service kube-auth-proxy -n openshift-ingress
    ```

    The expected output shows that the Service and correct ports are present, like the following example:

    ```bash
    # Expected output
    NAME              TYPE        CLUSTER-IP   EXTERNAL-IP   PORT(S)           AGE
    kube-auth-proxy   ClusterIP   172.30.31.69   <none>        8443/TCP,9000/TCP   41h
    ```


**Resolution**

1.  Verify the Gateway has a valid address by running the following command.

    ```bash
    $ oc get gateway data-science-gateway -n openshift-ingress -o jsonpath='{.status.addresses}'
    ```

    The expected output shows a valid IP address or hostname.

2.  Check if the `HTTPRoute` is properly configured by running the following command.

    ```bash
    $ oc describe httproute oauth-callback-route -n openshift-ingress
    ```

    The expected output confirms proper parent references and backend services.

3.  Ensure the `EnvoyFilter` is applied correctly by running the following command.

    ```bash
    $ oc describe envoyfilter authn-filter -n openshift-ingress
    ```

    The expected outputconfirms the proper configuration for `kube-auth-proxy`.


## The OIDC authentication fails {#_the_oidc_authentication_fails .section}

**Problem**

The OIDC authentication fails and you are unable to log in through the Gateway. You also experience symptoms such as redirect loops or explicit authentication errors after attempting to log in.

**Diagnosis**

1.  Check the `kube-auth-proxy` logs for specific error messages by running the following command.

    ```bash
    $ oc logs -l app=kube-auth-proxy -n openshift-ingress
    ```

    The expected output confirms that the OAuth2 Proxy is configured and starting on the specified ports.

2.  Verify the OIDC configuration in the `kube-auth-proxy` Secret by running the following command.

    ```bash
    $ oc get secret kube-auth-proxy-creds -n openshift-ingress -o yaml
    ```

    The expected output shows that the Secret contains the keys `OAUTH2_PROXY_CLIENT_ID`, `OAUTH2_PROXY_CLIENT_SECRET`, and `OAUTH2_PROXY_COOKIE_SECRET`. The output should look like the following example.

    ```bash
    # Expected output
    apiVersion: v1
    kind: Secret
    metadata:
      name: kube-auth-proxy-creds
      namespace: openshift-ingress
    type: Opaque
    data:
      OAUTH2_PROXY_CLIENT_ID: b2RoLWNsaWVudA==  # base64 encoded "data-science"
      OAUTH2_PROXY_CLIENT_SECRET: <base64-encoded-secret>
      OAUTH2_PROXY_COOKIE_SECRET: <base64-encoded-cookie-secret>
    ```

3.  Test the OIDC discovery endpoint by running the following command.

    ```bash
    curl -s https://your-keycloak-domain/realms/your-realm/.well-known/openid-configuration | jq .
    ```

    The expected output returns the complete JSON configuration, including valid endpoints for `issuer`, `authorization_endpoint`, and `token_endpoint`.


**Resolution**

1.  Log in to the OIDC provider \(for example, Keycloak\) and verify that the redirect URI registered for the client matches the expected endpoint on the Gateway: [`https://data-science-gateway.$CLUSTER_DOMAIN/oauth2/callback`](https://data-science-gateway.$CLUSTER_DOMAIN/oauth2/callback). Mismatches are a frequent cause of redirect loops.
2.  Check if the client secret is properly set by running the following command.

    ```bash
    echo $KEYCLOAK_CLIENT_SECRET | base64 -d
    ```

    The expected output matches the secret in your OIDC provider.

3.  Ensure that the issuer URL is accessible and correct by running the following command.

    ```bash
    curl -I https://keycloak.example.com/realms/your-realm/.well-known/openid-configuration
    ```

    The expected output returns `HTTP/2 200`.


## The dashboard is not accessible after authentication {#_the_dashboard_is_not_accessible_after_authentication .section}

**Problem**

After successfully authenticating with OIDC, you experience an authorization failure that prevents access to the dashboard. The failure results in 403 Forbidden errors while accessing the dashboard.

1.  Check the `odh-dashboard` Deployment status by running the following command.

    ```bash
    $ oc get deployment -n redhat-ods-applications rhods-dashboard
    ```

    The expected outcome confirms that the Pods are running, similar to the following example.

    ```bash
    NAME            READY   UP-TO-DATE   AVAILABLE   AGE
    rhods-dashboard   2/2     2            2          7h42m
    ```

2.  Check the dashboard logs for any authorization errors by running the following command.

    ```bash
    $ oc logs -l app=rhods-dashboard -n redhat-ods-applications
    ```

    In the expected output, the logs confirm the Dashboard is running and ready to serve requests.

3.  Verify the user permissions by running the following command.

    ```bash
    $ oc auth can-i get projects --as=your-username
    ```

    The expected output confirms that the user has the required access.


**Resolution**

1.  Ensure that you have cluster-level RBAC permissions by running the following command.

    ```bash
    $ oc adm policy add-cluster-role-to-user view your-username
    ```

    The expected output confirms that the view cluster role has been added to the user.

2.  Verify that the `odh-dashboard` HTTPRoute is properly configured with correct parent references \(linking it to the Gateway\) by running the following command.

    ```bash
    $ oc get httproute rhods-dashboard -n redhat-ods-applications -o yaml
    ```

    The expected output shows proper parent references to the Gateway.

3.  Check if the user is in the expected groups that may have roles bound to them required by the dashboard.

    ```bash
    $ oc get user your-username -o yaml
    ```

    The expected output confirms that the user is in the `odh-users` group.
