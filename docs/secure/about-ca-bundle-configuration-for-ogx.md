---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# CA bundle configuration for OGX {#about-ca-bundle-configuration-for-ogx}

By default, the OGX server image trusts only public Certificate Authorities \(CAs\). To enable the OGX server to communicate over TLS with external inference, embedding, or vector store providers that present self-signed certificates or certificates issued by a private CA, configure a custom CA bundle for the `OGXServer` custom resource \(CR\).

!!! important
    When you configure or change the CA bundle for a `OGXServer` CR, the OGX Operator restarts the OGX server pod so that the new certificates take effect. Plan for a brief service interruption when you apply or update the CA bundle on a `OGXServer` CR that is serving production traffic.

You have the following options for trusting a self-signed or private CA from the OGX server:

-   Add the CA to the cluster-wide CA bundle.
-   Add the CA to a custom CA bundle.
-   Provide a CA bundle that is only used for the OGX server.

The best pattern is to add the CA to the cluster-wide or custom CA bundle and then reference the resulting `odh-trusted-ca-bundle` config map from the `OGXServer` CR. The `odh-trusted-ca-bundle` config map is automatically maintained in every non-reserved namespace and contains both the cluster-wide CA bundle and any custom CAs that you have added through the `DSCInitialization` \(DSCI\) object. Alternatively, you can create a dedicated config map that contains certificates that are specific to the OGX server.

The source `ConfigMap` must use the `ogx.io/watch=true` label. The OGX Operator cache filters `ConfigMaps` with this label. Without it, the Operator cannot detect the `ConfigMap` and does not mount the CA bundle into the server pod.

When you reference a config map from the `spec.server.tlsConfig.caBundle` field of a `OGXServer` CR, the OGX Operator performs the following actions:

1.  Reads the CA certificates from the source config map and validates each certificate.
2.  Concatenates the valid certificates into a single bundle and stores the bundle in a managed config map that is named `<instance-name>-ca-bundle`.
3.  Mounts the managed config map into the OGX server pod at `/etc/ssl/certs/ca-bundle/ca-bundle.crt`.
4.  Sets the `SSL_CERT_FILE` environment variable on the server container so that TLS clients in the server use the bundle automatically.

When you change the source config map or the field reference, the OGX Operator regenerates the managed config map and restarts the OGX server pod so that the new certificates take effect.

For details about the supported `caBundle` fields, the validation rules, and the limits that the OGX Operator enforces, see *CA bundle configuration reference for OGX*.

## Additional resources

-   [Adding certificates to a cluster-wide CA bundle](adding-certificates-to-a-cluster-ca-bundle.md)
-   [Adding certificates to a custom CA bundle](adding-certificates-to-a-custom-ca-bundle.md)
-   [Configuring a CA bundle for OGX](configuring-a-ca-bundle-for-ogx.md)
-   [CA bundle configuration reference for OGX](ca-bundle-configuration-for-ogx.md)
