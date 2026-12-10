---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Securing OTLP endpoints with TLS {#securing-otlp-endpoints-with-tls}

The monitoring stack's OpenTelemetry Collector requires TLS on its OTLP receiver endpoints, using the cluster's configured TLS security profile.

## TLS profile and certificate sources {#tls-profile-and-certificate-sources .section}

The collector derives its minimum TLS version and cipher suites from the cluster's `TLSSecurityProfile`, with a floor of TLS 1.2. This is the same mechanism already used for the cluster and namespace Prometheus proxies.

Certificates come from the OpenShift service-CA by default, with cert-manager as the alternative. This matches the pattern used for the stack's admission webhook.

## What changes for existing plaintext senders {#what-changes-for-existing-plaintext-senders .section}

Red Hat OpenShift AI upgrades the monitoring stack automatically, and existing `Monitoring` custom resources need no manual changes. After the upgrade, plaintext OTLP on ports 4317 and 4318 is rejected. Configure any workload that sends telemetry directly to the collector to use TLS and trust the collector's certificate. For kserve and Distributed Inference with llm-d workloads, see Configuring kserve and llm-d exporters to trust the collector certificate.
