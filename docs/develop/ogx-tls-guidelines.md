---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# TLS guidelines {#ogx-tls-guidelines}

The Transport Layer Security \(TLS\) chain to the OGX Server from an external client has three layers.

-   **Layer 1 - External TLS, also known as Client to Gateway**: The Gateway API terminates TLS at the envoy ingress. Certificate management and cipher configurations are managed at the platform level.
-   **Layer 2 - \(Optional\) Server-level TLS, also known as east to west:** The OGX Server supports TLS for east-west encryption: mTLS between gateway and backend and for non-gateway deployments. When TLS is configured with `tls_certfile` and `tls_keyfile` parameters on the `ServerConfig` CR, the server enforces FIPS-approved cipher suites only.
-   **Layer 3 — Outbound TLS, OGX to external services:** Connections to cloud provider APIs including OpenAI, Azure, Bedrock, WatsonX, use TLS. Connections to self-hosted inference endpoints, including vLLM and Ollama, may use TLS depending on deployment configuration. Custom CA bundles can be configured for self-signed certificates.

## Server-level TLS and FIPS cipher enforcement {#_server_level_tls_and_fips_cipher_enforcement .section}

When TLS is enabled on the OGX Server, only FIPS 140-3 approved cipher suites are permitted. The server validates configured ciphers against an allowlist and raises a hard error if non-approved ciphers are specified. OpenShift AI requires minimum TLS version TLS 1.2. The minimum is enforced by Python 3.10\+ defaults and the server does not support TLS 1.0 or 1.1.

TLS is required by default. The OGX server refuses to start unless TLS certificates, `tls_certfile` and `tls_keyfile`, are configured or the `--insecure` flag is passed. Without either, `ogx stack run` exits with the following error: "TLS required: set tls\_certfile/tls\_keyfile in server config or pass '--insecure' to disable."

**Enforcement behavior:**

-   If TLS is configured but no ciphers are specified, the FIPS-approved list is applied automatically.
-   If TLS is configured with explicit ciphers, each cipher is validated against the approved list. Invalid ciphers cause a startup error.
-   If `--insecure` is set, TLS and cipher validation are bypassed entirely and the server runs plaintext HTTP.

**Supported cipher suites**

<table>
<thead>
<tr><th>Cipher suite</th><th>Key exchange</th><th>Authentication</th><th>Encryption</th><th>MAC</th></tr>
</thead>
<tbody>
<tr><td><p><code>ECDHE-ECDSA-AES128-GCM-SHA256</code></p></td><td><p>ECDHE</p></td><td><p>ECDSA</p></td><td><p>AES-128-GCM</p></td><td><p>SHA-256</p></td></tr>
<tr><td><p><code>ECDHE-RSA-AES128-GCM-SHA256</code></p></td><td><p>ECDHE</p></td><td><p>RSA</p></td><td><p>AES-128-GCM</p></td><td><p>SHA-256</p></td></tr>
<tr><td><p><code>ECDHE-ECDSA-AES256-GCM-SHA384</code></p></td><td><p>ECDHE</p></td><td><p>ECDSA</p></td><td><p>AES-256-GCM</p></td><td><p>SHA-384</p></td></tr>
<tr><td><p><code>ECDHE-RSA-AES256-GCM-SHA384</code></p></td><td><p>ECDHE</p></td><td><p>RSA</p></td><td><p>AES-256-GCM</p></td><td><p>SHA-384</p></td></tr>
<tr><td><p><code>DHE-RSA-AES128-GCM-SHA256</code></p></td><td><p>DHE</p></td><td><p>RSA</p></td><td><p>AES-128-GCM</p></td><td><p>SHA-256</p></td></tr>
<tr><td><p><code>DHE-RSA-AES256-GCM-SHA384</code></p></td><td><p>DHE</p></td><td><p>RSA</p></td><td><p>AES-256-GCM</p></td><td><p>SHA-384</p></td></tr>
</tbody>
</table>

## CA bundle configuration {#_ca_bundle_configuration .section}

The OGX operator manages custom CA bundles for outbound TLS connections to external services with self-signed or internal CA certificates.

The CA bundle is configured in the `spec.tls.trust.caCertificates` on the OGXServer CRD.

Security controls on CA bundle reference: \* Maximum bundle size: 10MB. This maximum prevents resource exhaustion. \* Maximum certificate count: 1000. \* PEM format validation before processing. Only valid X.509 CERTIFICATE blocks are extracted. \* Validation errors prevent deployment with clear error messages in CR status. \* Source ConfigMaps must be same-namespace, cross-namespace references are not supported.

Example `caCertificates` configuration:

\+

```yaml
spec:
  tls:
    trust:
      caCertificates:
        - name: odh-trusted-ca-bundle
          key: ca-bundle.crt        # CNO-injected cluster CAs
        - name: odh-trusted-ca-bundle
          key: odh-ca-bundle.crt    # User-specified custom CAs
```

**CA lifecycle:**

1.  The platform administrator creates a `ConfigMap` containing PEM-encoded CA certificates in the same namespace as the OGXServer, with label `ogx.io/watch: "true"`.
2.  The operator controller reads and validates certificates from the source `ConfigMaps`.
3.  Valid certificates are concatenated into a single PEM file.
4.  The operator creates a managed `ConfigMap` called `{instance-name}-ca-bundle`.
5.  The managed `ConfigMap` is mounted at `/etc/ssl/certs/ca-bundle/ca-bundle.crt`.
6.  `SSL_CERT_FILE` is set automatically to point to the mounted bundle.
7.  The Pods restart automatically when the source CA bundle `ConfigMap` changes.
