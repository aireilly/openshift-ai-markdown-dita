---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a Tempo instance for trace storage {#deploying-tempo-for-llmd-tracing}

You can store and inspect distributed traces from Distributed Inference with llm-d deployments by configuring a `TempoMonolithic` instance with a Jaeger user interface.

## Prerequisites

-   You have installed the Red Hat build of Tempo Operator.
-   You have `cluster-admin` access.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Create a namespace for the Tempo deployment:

    ```terminal
    $ oc new-project tempo-system
    ```

2.  Save the following YAML to a file named `tempo-monolithic.yaml`. Create a `TempoMonolithic` custom resource:

    ```yaml
    apiVersion: tempo.grafana.com/v1alpha1
    kind: TempoMonolithic
    metadata:
      name: tempo-llmd
      namespace: tempo-system
    spec:
      storage:
        traces:
          backend: memory
      jaegerui:
        enabled: true
        route:
          enabled: true
      ingestion:
        otlp:
          grpc:
            enabled: true
          http:
            enabled: true
    ```

    where:

    `storage.traces.backend`
    :   Specifies the trace storage backend. The value `memory` provides temporary, in-memory storage for development and testing.

    `jaegerui.enabled`
    :   Enables the Jaeger user interface for trace visualization.

    `jaegerui.route.enabled`
    :   Creates a `Route` for external access to the Jaeger user interface.

    `ingestion.otlp.grpc.enabled`
    :   Enables ingestion of telemetry data by using OTLP over gRPC.

    `ingestion.otlp.http.enabled`
    :   Enables ingestion of telemetry data by using OTLP over HTTP.

        !!! note
            The `memory` backend does not persist traces after the Tempo pod restarts. For production environments, configure a supported persistent storage backend.

3.  Apply the `TempoMonolithic` custom resource:

    ```terminal
    $ oc apply -f tempo-monolithic.yaml
    ```

4.  Wait for the Tempo instance to be ready:

    ```terminal
    $ oc get tempomonolithic tempo-llmd -n tempo-system -w
    ```

    Wait until the `READY` status shows `True`.

5.  Retrieve the Jaeger user interface route URL:

    ```terminal
    $ oc get route -n tempo-system
    ```

    Example output:

    ```terminal
    NAME                         HOST/PORT
    tempo-tempo-llmd-jaegerui          tempo-tempo-llmd-jaegerui-tempo-system.apps.example.com
    ```


## Verification

1.  Verify that the `TempoMonolithic` custom resource shows `READY=True`:

    ```terminal
    $ oc get tempomonolithic tempo-llmd -n tempo-system
    ```

    The output shows `READY` status as `True`.

2.  Verify that Tempo pods are running in the `tempo-system` namespace:

    ```terminal
    $ oc get pods -n tempo-system
    ```

    All pods show `Running` status.

3.  Verify that the Jaeger user interface route is accessible:

    ```terminal
    $ oc get route tempo-tempo-llmd-jaegerui -n tempo-system -o jsonpath='{.spec.host}'
    ```

    The output shows the route hostname.
