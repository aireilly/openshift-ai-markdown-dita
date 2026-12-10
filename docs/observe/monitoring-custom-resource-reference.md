---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Monitoring custom resource reference {#monitoring-custom-resource-reference}

Look up the fields, ports, and endpoints of the `Monitoring` custom resource.

## Monitoring custom resource identity {#monitoring-custom-resource-identity .section}

| Field | Value |
|---|---|
| API group and version | `services.platform.opendatahub.io/v1alpha1` |
| Kind | `Monitoring` |
| Scope | Cluster-scoped, singleton. The resource name must be `default-monitoring`. |

## Monitoring custom resource spec fields {#monitoring-custom-resource-spec-fields .section}

| Field | Type | Description |
|---|---|---|
| `managementState` | Enum: `Managed`, `Removed`. Default `Managed`. | Whether the Operator actively manages or removes the component. |
| `metrics.exporters` | Map, OpenTelemetry Collector exporter format. Maximum 10 entries. | Custom metrics exporters for external tools. The names `prometheus` and `otlp/tempo` are reserved. |
| `metrics.replicas` | Integer | Number of MonitoringStack replicas. |
| `metrics.storage` | Object \(`retention`, `size`\) | Built-in MonitoringStack backend. Omit when using exporters only. |
| `traces.exporters` | Map, OpenTelemetry Collector exporter format | Custom trace exporters for external tools. |
| `traces.sampleRatio` | String, `0.0`–`1.0` | Trace sampling rate. |
| `traces.storage` | Object \(`backend`, `size`, `retention`\) | Built-in Tempo backend. Omit when using exporters only. |
| `logs.inferenceNamespaces` | Array of strings | Namespaces whose application logs are forwarded to Loki. |
| `logs.storage` | Object \(`type: s3`, `secretName`, `storageClassName`, `credentialMode`\) | Required. LokiStack storage backend shared by log forwarding and usage logs. |
| `alerting` | Object | Prometheus alerting rule configuration. |
| `collectorReplicas` | Integer | OpenTelemetry Collector replica count. Defaults to 1 on single-node clusters and 2 on multi-node clusters. |
| `usageLogs` | Object | Usage-log configuration. |
| `namespace` | String | Target namespace for the monitoring stack's resources. |

## Monitoring stack ports and endpoints {#monitoring-stack-ports-and-endpoints .section}

| Service | Port | Protocol | Encryption |
|---|---|---|---|
| OpenTelemetry Collector \(monitoring telemetry\) | 8890/TCP | HTTPS | TLS \(service-CA\) |
| OpenTelemetry Collector \(Prometheus scrape\) | 8889/TCP | HTTPS | TLS \(service-CA\) |
| Prometheus cluster proxy | 8443/TCP | HTTPS | TLS \(service-CA\) |
| Prometheus namespace proxy | 8443/TCP | HTTPS | TLS \(service-CA\) |
| Thanos querier proxy | 8443/TCP | HTTPS | TLS \(service-CA\) |
| OTLP receiver \(gRPC\) | 4317/TCP | OTLP | TLS, required starting with this release |
| OTLP receiver \(HTTP\) | 4318/TCP | OTLP | TLS, required starting with this release |
| Mutating webhook | 9443/TCP | HTTPS | TLS \(cert-manager\) |
