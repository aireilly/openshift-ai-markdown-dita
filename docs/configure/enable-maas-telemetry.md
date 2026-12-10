---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable telemetry for Models-as-a-Service {#enable-maas-telemetry}

In Red Hat OpenShift AI, you can enable telemetry in the `MaasTenantConfig` custom resource to collect usage metrics from Models-as-a-Service \(MaaS\) inference requests.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have installed Red Hat OpenShift AI.
-   You have deployed Models-as-a-Service.

## About this task

Telemetry configures the MaaS gateway to generate Prometheus metrics about model usage, including token consumption, request counts, and model-specific usage patterns. These metrics are displayed in the MaaS observability dashboard.

## Procedure

1.  Enable telemetry using the OpenShift console:

    1.  In the OpenShift console, navigate to **Administration** → **CustomResourceDefinitions**.

    2.  Search for `MaasTenantConfig` and click the resource name.

    3.  Click the **Instances** tab.

    4.  Click **default-tenant**.

    5.  Click the **YAML** tab.

    6.  In the YAML editor, locate the `spec` section and add or update the `telemetry` configuration:

        ```yaml
        spec:
          telemetry:
            enabled: true
            metrics:
              captureOrganization: true
              captureUser: false
              captureGroup: false
              captureModelUsage: true
        ```

        The patch uses the following fields:

        `enabled: true`
        :   Activates TelemetryPolicy and Istio Telemetry to collect MaaS usage metrics.

        `captureOrganization`
        :   Includes organization identifiers in metrics. Default is `true`.

        `captureUser`
        :   Includes user labels in metrics. Default is `false` due to privacy and cardinality considerations. Enabling this option with a large number of users can significantly increase Prometheus database size.

        `captureGroup`
        :   Includes group labels in metrics. Default is `false` to reduce metric cardinality.

        `captureModelUsage`
        :   Tracks model-specific usage patterns. Default is `true`.

    7.  Click **Save**.

        Alternatively, you can configure the resource using the command line:

        ```terminal
        $ oc patch maastenantconfigs.maas.opendatahub.io default-tenant -n models-as-a-service \
          --type merge \
          -p '{
            "spec": {
              "telemetry": {
                "enabled": true,
                "metrics": {
                  "captureOrganization": true,
                  "captureUser": false,
                  "captureGroup": false,
                  "captureModelUsage": true
                }
              }
            }
          }'
        ```


## Verification

1.  In the OpenShift console, navigate to **Observe** → **Metrics**.
2.  In the query field, enter the following metric name:

    ```text
    authorized_calls
    ```

3.  Click **Run queries**.

If telemetry is enabled, the query returns MaaS usage metrics with labels such as `subscription`, `limitador_namespace`, and optionally `model` depending on your telemetry configuration.

## Additional resources

-   [MaasTenantConfig custom resource reference](maas-tenant-config-reference.md)
