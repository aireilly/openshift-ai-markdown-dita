---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View traces in external tracing platforms {#viewing-traces-in-external-tracing-platforms}

When tracing is enabled in the `DataScienceClusterInitialization` \(DSCI\) custom resource, OpenShift AI deploys the Red Hat build of Tempo as the tracing backend and the Red Hat build of OpenTelemetry Collector \(OTC\) to receive and route trace data.

## Prerequisites

-   A cluster administrator has enabled tracing as part of the observability stack in the DSCI configuration.
-   You have access to the monitoring namespace, for example `redhat-ods-monitoring`.
-   You have network access or cluster administrator privileges to create a route or port forward from the cluster.
-   Your application is instrumented with an OpenTelemetry SDK or library to generate and export trace data.

## About this task

To view and analyze traces outside of OpenShift AI, complete the following tasks:

-   Configure your instrumented applications to send traces to the OpenTelemetry Collector.
-   Connect your preferred visualization tool, such as Grafana or Jaeger, to the Tempo Query API.

## Procedure

1.  Find the OpenTelemetry Collector endpoint.

    The OpenTelemetry Collector receives trace data from instrumented applications by using the OpenTelemetry Protocol \(OTLP\).

    1.  In the OpenShift web console, navigate to **Networking** → **Services**.

    2.  In the **Project** list, select the monitoring namespace, for example, `redhat-ods-monitoring`.

    3.  Locate the Service named `data-science-collector-collector-headless` associated with the OpenTelemetry Collector.

    4.  Use the Service name or ClusterIP as the OTLP endpoint in your application configuration.

        Your application must export traces to one of the following ports on the collector service:

        <div>

        -   gRPC: `4317`
        -   HTTP: `4318`

            Starting with OpenShift AI 3.6, the collector requires TLS on both OTLP receivers. Use an `https` endpoint and set `OTEL_EXPORTER_OTLP_CERTIFICATE` to the service CA bundle. Workloads on OpenShift AI mount the bundle at `/var/run/secrets/kubernetes.io/serviceaccount/service-ca.crt`.

            Example environment variables:

            ```terminal
            OTEL_EXPORTER_OTLP_ENDPOINT=https://data-science-collector-collector-headless.redhat-ods-monitoring.svc.cluster.local:4318
            OTEL_EXPORTER_OTLP_CERTIFICATE=/var/run/secrets/kubernetes.io/serviceaccount/service-ca.crt
            ```

            !!! note
                For gRPC, use port `4317` with the same `https` scheme.

            !!! note
                See the [Red Hat build of OpenTelemetry documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/red_hat_build_of_opentelemetry/index) for details about configuring application instrumentation.

        </div>

2.  Connect your visualization tool to the Tempo query service.

    You can use a visualization tool, such as Grafana or Jaeger, to query and display traces from the Red Hat build of Tempo deployed by OpenShift AI.

    1.  In the OpenShift web console, navigate to **Networking** → **Services**.

    2.  In the **Project** list, select the monitoring namespace, for example, `redhat-ods-monitoring`.

    3.  Locate the Service named `tempo-query` or `tempo-query-frontend`.

    4.  To make the service accessible to external tools, a cluster administrator must perform one of the following actions:

        <div>

        -   Create a route: Expose the Tempo Query service externally by creating an OpenShift route.
        -   Use port forwarding: Temporarily forward a local port to the Tempo Query service by using the OpenShift CLI \(`oc`\):

            ```terminal
            $ oc port-forward svc/tempo-query-frontend 3200:3200 -n redhat-ods-monitoring
            ```

            After the port is forwarded, connect your visualization tool to the Tempo Query API endpoint, for example:

            ```terminal
            http://localhost:3200
            ```

            !!! note
                See the [Tempo Operator documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_distributed_tracing_platform/3.10/html/installing_distributed_tracing/index) for details about connecting to Tempo.

        </div>


## Verification

1.  Confirm that your instrumented application is generating and exporting trace data.
2.  Verify that the OpenTelemetry Collector pod is running in the monitoring namespace:

    ```terminal
    $ oc get pods -n redhat-ods-monitoring | grep collector
    ```

    The `data-science-collector-collector-*` pod should display a **Running** status.

3.  Access your visualization tool and confirm that new traces appear in the trace list or search view.
