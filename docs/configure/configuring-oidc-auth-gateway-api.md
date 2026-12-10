---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure OIDC for the centralized authentication service {#configuring-oidc-auth-gateway-api}

As an OpenShift AI administrator, you can configure an OpenID Connect \(OIDC\) authentication for the centralized authentication service using parameters from your external OIDC identity provider.

## Prerequisites

-   You have configured the OpenShift cluster for direct authentication with an external OIDC identity provider.
    -   To configure OpenShift for direct authentication, follow the appropriate OpenShift documentation: [Enabling direct authentication with an external OIDC identity provider](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/external-auth).
    -   To configure OpenShift for direct authentication using ROSA, follow the appropriate Red Hat OpenShift Service on AWS documentation: [Creating an OpenID Connect configuration](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/install_clusters/rosa-hcp-cluster-no-cni#rosa-sts-byo-oidc_rosa-hcp-cluster-no-cni).

!!! note
    You must configure OpenShift for direct authentication using the same OIDC provider that the Gateway uses.

-   You have successfully installed and deployed OpenShift AI.
    -   You have deployed the DataScienceCluster \(DSC\) and DSCInitialization. For more information, see [Installing and deploying OpenShift AI](../install/installing-and-deploying-openshift-ai.md).
    -   You have deployed the OpenShift AI Operator in the `rhods-operator` namespace.
    -   You have enabled Gateway API support on OCP 4.19.9 or later.
    -   You have the following external authentication provider details:
        -   Issuer URL
        -   Client ID
        -   Client Secret
        -   Realm name \(for Keycloak\)
    -   You have cluster administrator access which is required to create secrets and configure `GatewayConfig`.

For detailed step-by-step instructions, troubleshooting, and field definitions, refer to the OpenShift documentation on [Configuring an external OIDC identity provider](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/external-auth#external-auth-configuring_external-auth).

## About this task

!!! important
    To ensure proper functionality, you must configure the OpenShift cluster for direct authentication with an external OIDC identity provider before configuring the central authentication service.

## Procedure

1.  In the OpenShift CLI \(`oc`\), verify the OpenShift authentication type by running the following command:

    ```bash
    $ oc get authentication.config/cluster -o jsonpath='{.spec.type}'
    ```

    If the authentication is successful, you will see the following output: `OIDC`

2.  Verify that your OIDC provider is configured as expected by running the following command:

    ```bash
    $ oc get authentication.config/cluster -o jsonpath='{.spec.oidcProviders[*].name}'
    ```

    If the OIDC configuration is successful, you will see your provider name \(e.g., `keycloak`\).

3.  Verify that the `kube-apiserver` has rolled out changes as expected.

    ```bash
    $ oc get co kube-apiserver
    ```

    If success is indicated, the expected output should look like the following example:

    ```
    NAME              VERSION   AVAILABLE   PROGRESSING   DEGRADED   SINCE
    kube-apiserver    4.14.9    True        False         False      1d
    ```

    !!! note
        The rollout can take 20 minutes or more. Wait until all nodes have the new revision before proceeding. You can proceed to Gateway configuration steps when `oc get authentication.config/cluster` shows `type: OIDC`, `oc get co kube-apiserver` shows the authentication rollout is complete, and you can successfully authenticate to OpenShift using OIDC credentials.

4.  Define the the following environment variables. You must replace the placeholder values with the actual details from your OIDC Identity Provider \(IdP\):

    ```bash
    # Replace with your actual values
    IDP_DOMAIN="<keycloak.example.com>"
    IDP_REALM="<your-realm>"
    IDP_CLIENT_ID="<your-client-id>"
    IDP_CLIENT_SECRET="<your-client-secret>"
    IDP_ISSUER_URL=”<https://keycloak.example.com/realms/your-realm>”
    ```

5.  Create the client secret in the `openshift-ingress` namespace:

    ```bash
    $ oc create secret generic idp-client-secret \
        --from-literal=clientSecret=$IDP_CLIENT_SECRET \
        -n openshift-ingress
    ```

6.  Update the `GatewayConfig` custom resource to enable OIDC authentication by patching it with the secret reference and OIDC details:

    ```bash
    $ oc patch gatewayconfig default-gateway --type='merge' -p='{
        "spec": {
          "oidc": {
            "issuerURL": "'$IDP_ISSUER_URL'",
            "clientID": "'$IDP_CLIENT_ID'",
            "clientSecretRef": {
              "name": "idp-client-secret",
              "key": "clientSecret"
            }
          }
        }
      }'
    ```

7.  Verify that the client secret has been created and that the `GatewayConfig` shows the correct OIDC configuration:

    ```bash
    $ oc get secret keycloak-client-secret -n openshift-ingress
    $ oc get gatewayconfig default-gateway -o jsonpath='{.spec.oidc}'
    ```

    Expected output for secret and `GatewayConfig` should look like the following example:

    ```bash
    # Expected output (for secret)
    NAME                     TYPE     DATA   AGE
    keycloak-client-secret   Opaque   1      2m
    # Expected output (for GatewayConfig)
    {"clientID":"your-client-id","clientSecretRef":{"key":"clientSecret","name":"idp-client-secret"},"issuerURL":"https://keycloak.example.com/realms/your-realm"}
    ```


## Verification

1.  After configuring and authenticating the Gateway for your identity provider, you need to ensure that you can access your OpenShift console.
    1.  Access the gateway by accessing the Console link:

        ```bash
        $ oc get consolelink
        ```

    2.  Login with your OIDC credentials and verify the following:
        1.  You are redirected to the OIDC provider login page. A successful authentication redirects back to the Gateway.
        2.  Your OpenShift AI components are accessible \(for example: Dashboard, Notebooks\).
2.  Check the `GatewayConfig` status to verify that the OIDC configuration was successfully provisioned:

    ```bash
    $ oc get gatewayconfig default-gateway -o yaml
    ```

    The expected output is the full YAML configuration of the `GatewayConfig` resource, showing the OIDC configuration details under `spec.oidc` and confirming successful deployment by displaying both the `Ready` and `ProvisioningSucceeded` conditions with a `status: "True"` value.

3.  Verify the `kube-auth-proxy` deployment is running successfully in the `openshift-ingress` namespace:

    ```bash
    $ oc get deployment kube-auth-proxy -n openshift-ingress
    ```

    The expected output looks like the following example:

    ```bash
    NAME              READY   UP-TO-DATE   AVAILABLE   AGE
    kube-auth-proxy   1/1     1            1           5m
    ```

4.  Check the status and accessibility of the `data-science-gateway`:

    ```bash
    $ oc get gateway data-science-gateway -n openshift-ingress
    ```

    The expected output looks like the following example:

    ```bash
    NAME                   CLASS                        ADDRESS                                                                        PROGRAMMED   AGE
    data-science-gateway   data-science-gateway-class   aa87f5da7f0c748d5aa63b4916604108-107643684.us-east-1.elb.amazonaws.com         True         5m
    ```

5.  Test the OIDC discovery endpoint by running the following command:

    ```bash
    curl -s https://keycloak.example.com/realms/your-realm/.well-known/openid-configuration
    ```

    The expected output is a JSON object containing the OIDC configuration endpoints \(`issuer`, `authorization_endpoint`, `token_endpoint`, etc.\) that confirm the OIDC provider is publicly discoverable.


## Next steps

Once the external OIDC is configured and authenticated, the Cluster Administrator must perform the necessary authorization by mapping external Identity Provider \(IdP\) groups to specific OpenShift `ClusterRoles` to grant access to projects and resources.

1.  Create a `ClusterRole` that grants users read and list access to OpenShift projects in the console:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: ClusterRole
    metadata:
      name: odh-projects-read
    rules:
    - apiGroups: ["project.openshift.io"]
      resources: ["projects"]
      verbs: ["get","list"]
    ```

2.  Bind the `odh-projects-read` ClusterRole to your IdP group \(for example, `odh-users`\).

    ```bash
    $ oc adm policy add-cluster-role-to-group odh-projects-read odh-users
    ```

3.  Grant the ability to create and manage new projects by assigning the built-in self-provisioner ClusterRole to your group.

    ```bash
    $ oc adm policy add-cluster-role-to-group self-provisioner odh-users
    ```


**Security considerations**

-   **Secret management**: Store OIDC client secrets securely and rotate them regularly.
-   **Network policies**: Consider implementing network policies to restrict access to the authentication proxy.
-   **TLS configuration**: Ensure all OIDC communication uses Transport Layer Security \(TLS\).
-   **Token validation**: While `kube-auth-proxy` validates tokens, ensure your OIDC provider is configured with appropriate token lifetimes.
-   **Audit logging**: Enable audit logging for authentication events.
