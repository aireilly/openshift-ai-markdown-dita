---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable Kuadrant observability for Models-as-a-Service {#enable-kuadrant-observability-maas}

In Red Hat OpenShift AI, you can enable observability in the `Kuadrant` custom resource to collect rate-limiting metrics for Models-as-a-Service usage tracking and monitoring.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have installed Red Hat OpenShift AI.
-   You have configured the observability stack for OpenShift AI. For more information, see [Observability configuration for Models-as-a-Service](maas-observability-configuration.md).

## About this task

`Kuadrant` uses `Limitador`, a rate-limiting service, to enforce the token limits defined in Models-as-a-Service \(MaaS\) subscriptions. When observability is enabled, Kuadrant creates a `PodMonitor` that configures Prometheus to scrape metrics from `Limitador`. These metrics track token consumption, request counts, and rate-limit violations, which are displayed in the MaaS observability dashboard for cost attribution and usage monitoring.

## Procedure

1.  Enable Kuadrant observability using the OpenShift console:

    1.  In the OpenShift console, navigate to **Administration** → **CustomResourceDefinitions**.

    2.  Search for `Kuadrant` and click the resource name.

    3.  Click the **Instances** tab.

    4.  Click **kuadrant**.

    5.  Click the **YAML** tab.

    6.  In the YAML editor, locate the `spec` section and add or update the observability configuration:

        ```yaml
        spec:
          observability:
            enable: true
        ```

        The patch uses the following fields:

        `enable: true`
        :   Enables the `Kuadrant` observability stack, which creates a `PodMonitor` resource that configures Prometheus to scrape rate-limiting metrics from `Limitador`. These metrics are used by the MaaS observability dashboard to track token consumption, request counts, and rate-limit violations.

    7.  Click **Save**.

        Alternatively, you can configure the resource using the command line:

        ```terminal
        $ oc patch kuadrant kuadrant -n kuadrant-system \
          --type merge \
          -p '{"spec":{"observability":{"enable":true}}}'
        ```


## Verification

-   Verify that the `Limitador``PodMonitor` was created:

    ```terminal
    $ oc get podmonitor kuadrant-limitador-monitor -n kuadrant-system
    ```

    Expected output shows the `PodMonitor` resource:

    ```text
    NAME                          AGE
    kuadrant-limitador-monitor    2m
    ```

-   Verify that the `Kuadrant` custom resource shows observability as enabled:

    ```terminal
    $ oc get kuadrant kuadrant -n kuadrant-system -o jsonpath='{.spec.observability.enable}'
    ```

    Expected output:

    ```text
    true
    ```

-   Verify that Prometheus is scraping metrics from `Limitador`:
    1.  In the OpenShift console, navigate to **Observe** → **Metrics**.
    2.  Run the following query to verify rate-limiting metrics are available:

        ```text
        limited_calls
        ```

        You should see metrics showing rate-limit violations by user and subscription. If no data appears, this is expected if no models have been accessed yet. The metric appears once users begin making requests to MaaS models.


## Next steps

-   [Enable telemetry for Models-as-a-Service](enable-maas-telemetry.md)
