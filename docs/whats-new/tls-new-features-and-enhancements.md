---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# TLS {#tls-new-features-and-enhancements}

TLS in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

Central TLS profile consistency
:   Supported Red Hat OpenShift AI 3.6 components inherit TLS settings from the cluster-wide TLS security profile configured on your OpenShift cluster. If the profile is invalid or a component cannot read it, the component stops and restarts until you correct the configuration or the required permissions. This behavior prevents the components from serving traffic with unverified TLS settings, but it can resemble a crash loop.

    The **Old** profile permits older cipher suites by design. Components negotiate HTTP/2 automatically when the selected TLS settings allow it, and fall back to HTTP/1.1 when they do not. Compatible components can use ML-KEM post-quantum key exchange, but support is best effort and not guaranteed.
