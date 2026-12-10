---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Exporting telemetry to Dynatrace and Datadog {#exporting-telemetry-dynatrace-datadog}

Configure the OpenTelemetry Collector to export metrics, traces, or logs to Dynatrace or Datadog.

## Prerequisites

-   A Dynatrace or Datadog endpoint and the credentials required to send telemetry to it.
-   The monitoring stack is deployed.

## About this task

You add an exporter to the `services.monitoring.dsci.metrics.exporters` or `services.monitoring.dsci.traces.exporters` field, using the OpenTelemetry Collector exporter format. The exporter names `prometheus` and `otlp/tempo` are reserved and cannot be reused. You can configure a maximum of 10 exporters.

## Procedure

1.  Add the Dynatrace or Datadog exporter configuration to your `observability-values.yaml` file.

    ```yaml
    services:
      monitoring:
        dsci:
          metrics:
            exporters:
              otlp/dynatrace-metrics:
                endpoint: https://<your-environment-id>.live.dynatrace.com:443/api/v2/otlp
                headers:
                  Authorization: Bearer <your-dynatrace-api-token>
          traces:
            exporters:
              otlp/dynatrace-traces:
                endpoint: https://<your-environment-id>.live.dynatrace.com:443/api/v2/otlp
                headers:
                  Authorization: Bearer <your-dynatrace-api-token>
    ```

    Replace the example endpoint and token with your own Dynatrace or Datadog values, and check the exact endpoint path and authentication header against your provider's current OTLP ingestion documentation, since these can change independently of this release. This example does not configure custom certificate trust.

2.  Apply the updated configuration by using the same Helm upgrade command or GitOps sync that you used to deploy the monitoring stack.


## Verification

Confirm that telemetry appears in your Dynatrace or Datadog environment after you generate traffic against a deployed model.
