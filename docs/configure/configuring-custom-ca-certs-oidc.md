---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure custom CA certificates for OIDC {#configuring-custom-ca-certs-oidc}

To establish a secure connection between `kube-auth-proxy` and an external OpenID Connect \(OIDC\) provider, and to validate the identity of the authentication provider securely, you can configure the Gateway controller to trust your OAuth or OIDC provider by creating a Secret and referencing it in the `GatewayConfig` resource.

## Prerequisites

-   You have cluster administrator access.
-   You have the CA certificate for your OAuth or OIDC provider.

## Procedure

1.  Create a Secret containing the custom CA certificate in the `openshift-ingress` namespace. This Secret must contain the CA certificate that signed the TLS certificate of your provider.

    ```bash
    $ oc create secret generic <oidc-ca-bundle> \
      --from-file=ca.crt=</path/to/your-ca.crt> \
      -n openshift-ingress
    ```

    !!! note
        Replace `<oidc_ca_bundle>` with a unique name for your bundle and `</path/to/your_ca.crt>` with the local path to your certificate file.

2.  Reference the Secret in the `GatewayConfig` resource by updating the `spec.providerCASecretName` field to the name of the Secret you created in the previous step. The Gateway controller mounts this Secret and configures the `kube-auth-proxy` to trust the CA.

    ```yaml
    apiVersion: opendatahub.io/v1alpha1
    kind: GatewayConfig
    metadata:
      name: gatewayconfig
    spec:
      # ... other spec fields (subdomain, ingressMode, etc.) ...
      providerCASecretName: oidc-ca-bundle
      # Optional, dev/test only - do not use in production:
      # insecureSkipVerify: true
    ```


## Verification

After you save the `GatewayConfig`, the Operator reconciles the changes and updates the `kube-auth-proxy` deployment.

-   Check that the `kube-auth-proxy` pods in the `openshift-ingress` namespace have restarted and are `Running`.
-   Log in to the dashboard to verify that authentication succeeds without TLS certificate errors.
