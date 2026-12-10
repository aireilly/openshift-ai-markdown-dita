---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure service token auth for the gateway API {#configuring-service-token-auth-gateway-api}

As an OpenShift AI administrator, you can configure service account token authentication for central authentication service to enable programmatic and CLI-based access using Kubernetes service account bearer tokens.

## Prerequisites

-   You have cluster administrator access.
-   You have installed OpenShift AI with Gateway API support enabled on OpenShift Container Platform 4.19.9 or later.

## About this task

!!! important
    Service account token authentication is designed for programmatic access, automation, and CLI tools. For interactive user access through a web browser, use OpenID Connect \(OIDC\) authentication instead.

## Procedure

1.  Create a `ServiceAccount` for your application or CLI tool:

    ```bash
    $ oc create serviceaccount my-app-sa -n <your-namespace>
    ```

    Replace `<your-namespace>` with your application namespace. For example, `redhat-ods-applications`.

2.  Grant the `ServiceAccount` appropriate RBAC permissions to access your services. The following example grants access to a specific service through the `kube-rbac-proxy`:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: my-app-service-access
    rules:
    - apiGroups: [""]
      resources: ["services/proxy"]
      resourceNames: ["my-service"]
      verbs: ["get", "create"]
    ```

    ```bash
    $ oc create -f role.yaml -n <your-namespace>
    $ oc create rolebinding my-app-service-access \
        --role=my-app-service-access \
        --serviceaccount=<your-namespace>:my-app-sa \
        -n <your-namespace>
    ```

3.  Generate a service account token for authentication.

    ```bash
    $ TOKEN=$(oc create token my-app-sa -n <your-namespace> --duration=1h)
    ```

    !!! note
        Set the token duration based on your security requirements. Kubernetes requires a minimum duration of 10 minutes.

4.  Get the Gateway URL.

    ```bash
    $ GATEWAY_URL=$(oc get route data-science-gateway -n openshift-ingress -o jsonpath='{.spec.host}')
    ```

5.  Access your service through the Gateway using the bearer token.

    ```bash
    $ curl -k -H "Authorization: Bearer ${TOKEN}" \
        "https://${GATEWAY_URL}/your-service-path"
    ```


## Verification

1.  Test authentication with your service account token.

    ```bash
    $ curl -k -i -H "Authorization: Bearer ${TOKEN}" \
        "https://${GATEWAY_URL}/your-service-path"
    ```

    A successful authentication returns HTTP 200. Requests with invalid or missing tokens return HTTP 403 or redirect to authentication.


**Security considerations**

-   **Token lifecycle management**: Service account tokens should have limited lifetimes. Use the `--duration` flag to set appropriate expiration times based on your security requirements.
-   **RBAC principle of least privilege**: Grant service accounts only the permissions they need to function. Avoid granting cluster-admin or overly broad permissions.
-   **Token storage**: Never commit service account tokens to source control. Store tokens securely using secrets management solutions.
-   **Token rotation**: Implement a token rotation strategy for long-running services. Regenerate tokens before expiration.
