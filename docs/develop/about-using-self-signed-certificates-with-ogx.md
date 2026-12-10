---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Self-signed certificates with OGX {#about-using-self-signed-certificates-with-ogx}

You can configure a `OGXServer` custom resource \(CR\) to trust certificates that are issued by self-signed or private Certificate Authorities \(CAs\). This configuration enables the OGX server to establish secure TLS connections to external inference, embedding, or vector store providers.

To configure a custom CA bundle, you reference a config map that contains the CA certificates from the `spec.server.tlsConfig.caBundle` field of the CR. The OGX Operator validates the certificates, mounts a concatenated bundle into the OGX server pod, and sets the `SSL_CERT_FILE` environment variable so that TLS clients in the server trust the bundle automatically.

!!! important
    When you configure or change the CA bundle for a `OGXServer` CR, the OGX Operator restarts the OGX server pod so that the new certificates take effect. Plan for a brief service interruption when you apply or update the CA bundle on a `OGXServer` CR that is serving production traffic.

## Additional resources

-   [Configuring a CA bundle for OGX - connected environment](../secure/configuring-a-ca-bundle-for-ogx.md)
-   [Configuring a CA bundle for OGX - disconnected environment](../secure/configuring-a-ca-bundle-for-ogx.md)
