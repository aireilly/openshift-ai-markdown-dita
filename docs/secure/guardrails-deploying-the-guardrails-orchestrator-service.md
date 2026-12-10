---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy the Guardrails Orchestrator {#deploying-the-guardrails-orchestrator-service}

You can deploy a Guardrails Orchestrator instance in your namespace to monitor elements, such as user inputs to your Large Language Model \(LLM\).

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You are familiar with how to create a `configMap` for monitoring a user-defined workflow. You perform similar steps in this procedure. See [Understanding config maps](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/nodes/working-with-pods#nodes-pods-configmap-overview_configmaps).
-   You have configured KServe to use `RawDeployment` mode. For more information, see [Deploying models on the model serving platform](../deploy/deploying-models-on-the-model-serving-platform.md).
-   You have configured the `spec.kserve.rawDeploymentServiceConfig` field to `Headed` in your `DataScienceCluster`.
-   You have the TrustyAI component in your OpenShift AI `DataScienceCluster` set to `Managed`.
-   You have a large language model \(LLM\) for chat generation or text classification, or both, deployed in your namespace.

## Procedure

1.  Deploy your Orchestrator config map:

    ```terminal
    $ oc apply -f <ORCHESTRATOR CONFIGMAP>.yaml -n <TEST_NAMESPACE>
    ```

2.  Optional: Deploy your Guardrails gateway config map:

    ```terminal
    $ oc apply -f <GUARDRAILS GATEWAY CONFIGMAP>.yaml -n <TEST_NAMESPACE>
    ```

3.  Create a Guardrails Orchestrator custom resource. Make sure that the `orchestratorConfig` and `guardrailsGatewayConfig` match the names of the resources you created in steps 1 and 2.

    **Example `orchestrator_cr.yaml` CR**

    ```yaml
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: GuardrailsOrchestrator
    metadata:
      name: guardrails-orchestrator-sample
      annotations:
        security.opendatahub.io/enable-auth: "true"
    spec:
      orchestratorConfig: <orchestrator_configmap>
      guardrailsGatewayConfig: <guardrails_gateway_configmap>
      customDetectorsConfig:  <custom_detectors_config>
      autoConfig:
        - <auto_config_settings>
      enableBuiltInDetectors: True
      enableGuardrailsGateway: True
      logLevel: INFO
      tlsSecrets:
        - <tls_secret_1_to_mount>
        - ...
        - <tls_secret_2_to_mount>
      otelExporter:
        - <open_telemetry_config>
      env:
        - name: MODEL_TOKEN
          valueFrom:
            secretKeyRef:
              name: api-token-secret
              key: token
      replicas: 1
    ```

    If desired, the TrustyAI controller can automatically generate an `orchestratorConfig` and `guardrailsGatewayConfig` based on the available resources in your namespace. To access this, include the `autoConfig` parameter inside your Custom Resource, and see *Auto Configuring Guardrails* for documentation on its usage.

    **Annotations from example `orchestrator_cr.yaml` CR**

    <table>
    <thead>
    <tr><th>Annotation</th><th>Description</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>security.opendatahub.io/enable-auth</code> <b>(optional)</b></p></td><td><p>Boolean value to control whether the Guardrails Orchestrator routes will be authenticated by using the kube-rbac-proxy. If set to <code>true</code>, the created routes to the Guardrails Orchestrator, Guardrails Gateway, and built-in detectors will all require authentication headers in the form <code>Authentication: Bearer $xyz</code> for access.</p></td></tr>
    </tbody>
    </table>

    **Parameters from example `orchestrator_cr.yaml` CR**

    <table>
    <thead>
    <tr><th>Parameter</th><th>Description</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>orchestratorConfig</code> <b>(optional)</b></p></td><td><p>The name of the <code>ConfigMap</code> object that contains generator, detector, and chunker arguments. If using <code>autoConfig</code>, this field can be omitted.</p></td></tr>
    <tr><td><p><code>guardrailsGatewayConfig</code> <b>(optional)</b></p></td><td><p>The name of the ConfigMap object that specifies gateway configurations. This field can be omitted if you are not using the Guardrails Gateway or are using <code>autoConfig</code>.</p></td></tr>
    <tr><td><p><code>customDetectorsConfig</code> <b>(optional)</b></p></td><td><p>This feature is in development preview.</p></td></tr>
    <tr><td><p><code>autoConfig</code> <b>(optional)</b></p></td><td><p>A list of paired name and value arguments to define how the Guardrails AutoConfig. Any manually-specified configuration files in <code>orchestratorConfig</code> or <code>guardrailsGatewayConfig</code> takes precedence over the automatically-generated configuration files.</p><ul><li><p><code>inferenceServiceToGuardrail</code> - The name of the inference service you want to guardrail. This should exactly match the model name provided when deploying the model. For a list of valid names, you can run <code>oc get isvc -n $NAMESPACE</code></p></li><li><p><code>detectorServiceLabelToMatch</code> - A string label to use when searching for available detector servers. All inference services in your namespace with the label <code>$detectorServiceLabelToMatch: true</code> is automatically configured as a detector.</p><p>See <i>Auto Configuring Guardrails</i> for more information.</p></li></ul></td></tr>
    <tr><td><p><code>enableBuiltInDetectors</code> <b>(optional)</b></p></td><td><p>A boolean value to inject the built-in detector sidecar container into the Orchestrator pod. The built-in detector is a lightweight HTTP server containing several available guardrailing algorithms.</p></td></tr>
    <tr><td><p><code>enableGuardrailsGateway</code> <b>(optional)</b></p></td><td><p>A boolean value to enable controlled interaction with the Orchestrator service by enforcing stricter access to its exposed endpoints. It provides a mechanism of configuring detector pipelines, and then provides a unique <code>/v1/chat/completions</code> endpoint per configured detector pipeline.</p></td></tr>
    <tr><td><p><code>disableOrchestrator</code> <b>(optional)</b></p></td><td><p>A boolean value to control whether the Guardrails Orchestrator is included in the deployment. This is intended for standalone built-in detector use cases, such as when you want to interface with the built-in detectors but do not need orchestration capabilities, for example, when using ogx. If <code>disableOrchestrator</code> is set to <code>true</code>, then <code>enableBuiltInDetectors</code> must be also set to <code>true</code>.</p></td></tr>
    <tr><td><p><code>otelExporter</code> <b>(optional)</b></p></td><td><p>A list of paired name and value arguments for configuring OpenTelemetry traces or metrics, or both:</p><ul><li><p><code>otlpProtocol</code> - Sets the protocol for all the OpenTelemetry protocol (OTLP) endpoints. Valid values are <code>grpc</code> (default) or <code>http</code></p></li><li><p><code>otlpTracesEndpoint</code> - Sets the OTLP endpoint. Default values are <code>localhost:4317</code> for <code>grpc</code> and <code>localhost:4318</code> for <code>http</code></p></li><li><p><code>otlpMetricsEndpoint</code> - Overrides the default OTLP metrics endpoint</p></li><li><p><code>enableTraces</code> - Whether to enable tracing data export, default false</p></li><li><p><code>enableMetrics</code> - Whether to enable metrics data export, default false</p></li></ul></td></tr>
    <tr><td><p><code>logLevel</code> <b>(optional)</b></p></td><td><p>The log level to be used in the Guardrails Orchestrator- available values are <code>Error</code>, <code>Warn</code>, <code>Info</code> (default), <code>Debug</code>, and <code>Trace</code>.</p></td></tr>
    <tr><td><p><code>tlsSecrets</code> <b>(optional)</b></p></td><td><p>A list of names of <code>Secret</code> objects to mount to the Guardrails Orchestrator container. All secrets provided here are mounted into the directory <code>/etc/tls/$SECRET_NAME</code> for use in your Orchestrator config TLS configuration. Each secret should contain a <code>tls.crt</code> and a <code>tls.key</code> field.</p></td></tr>
    <tr><td><p><code>env</code> <b>(optional)</b></p></td><td><p>A list of environment variables to set in the Guardrails Orchestrator deployment containers. These environment variables are created for every non-kube-rbac-proxy container, including the orchestrator, gateway, and built-in-detectors containers. You can use environment variables to pass API tokens and other configuration values. For more information on defining environment variables, see <a href="https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/">Define Environment Variables for a Container</a>.</p></td></tr>
    <tr><td><p><code>replicas</code></p></td><td><p>The number of Orchestrator pods to create.</p></td></tr>
    </tbody>
    </table>

4.  Deploy the Orchestrator CR, which creates a service account, deployment, service, and route object in your namespace:

    ```terminal
    oc apply -f orchestrator_cr.yaml -n <TEST_NAMESPACE>
    ```


## Verification

-   Confirm that the Orchestrator and LLM pods are running:

    ```terminal
    $ oc get pods -n <TEST_NAMESPACE>
    ```

    **Example response**

    ```terminal
    NAME                                       READY   STATUS    RESTARTS   AGE
    guardrails-orchestrator-sample             3/3     Running   0          3h53m
    ```

-   Query the `/health` endpoint of the Orchestrator route to check the current status of the detector and generator services. If a `200 OK` response is returned, the services are functioning normally:

    ```terminal
    $ GORCH_ROUTE_HEALTH=$(oc get routes guardrails-orchestrator-sample-health -o jsonpath='{.spec.host}' -n <TEST_NAMESPACE)
    ```

    ```terminal
    $ curl -v https://$GORCH_ROUTE_HEALTH/health
    ```

    **Example response**

    ```terminal
    *   Trying ::1:8034...
    * connect to ::1 port 8034 failed: Connection refused
    *   Trying 127.0.0.1:8034...
    * Connected to localhost (127.0.0.1) port 8034 (#0)
    > GET /health HTTP/1.1
    > Host: localhost:8034
    > User-Agent: curl/7.76.1
    > Accept: */*
    >
    * Mark bundle as not supporting multiuse
    < HTTP/1.1 200 OK
    < content-type: application/json
    < content-length: 36
    < date: Fri, 31 Jan 2025 14:04:25 GMT
    <
    * Connection #0 to host localhost left intact
    {"fms-guardrails-orchestr8":"0.1.0"}
    ```
