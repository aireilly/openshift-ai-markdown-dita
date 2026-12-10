---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure monitoring for the model serving platform {#configuring-monitoring-for-the-model-serving-platform}

The model serving platform includes metrics for [supported runtimes](../deploy/supported-model-serving-runtimes.md) of the KServe component. KServe does not generate its own metrics and relies on the underlying model-serving runtimes to provide them. The set of available metrics for a deployed model depends on its model-serving runtime.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have created OpenShift Service Mesh and Knative Serving instances and installed KServe.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You are familiar with [creating a config map](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/monitoring/configuring-core-platform-monitoring#preparing-to-configure-the-monitoring-stack) for monitoring a user-defined workflow. You will perform similar steps in this procedure.
-   You are familiar with [enabling monitoring](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/monitoring/configuring-user-workload-monitoring#enabling-monitoring-for-user-defined-projects-uwm_preparing-to-configure-the-monitoring-stack-uwm) for user-defined projects in OpenShift. You will perform similar steps in this procedure.
-   You have [assigned](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/monitoring/configuring-user-workload-monitoring#granting-users-permission-to-monitor-user-defined-projects_preparing-to-configure-the-monitoring-stack-uwm) the `monitoring-rules-view` role to users that will monitor metrics.
-   You have installed the cert-manager Operator in OpenShift by using the web console as described in [Installing the cert-manager Operator for Red Hat OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/security_and_compliance/cert-manager-operator-for-red-hat-openshift#installing-the-cert-manager-operator-for-red-hat-openshift).

## About this task

In addition to runtime metrics for KServe, you can also configure monitoring for OpenShift Service Mesh. The OpenShift Service Mesh metrics help you to understand dependencies and traffic flow between components in the mesh.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Define a `ConfigMap` object in a YAML file called `uwm-cm-conf.yaml` with the following contents:

    ```
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: user-workload-monitoring-config
      namespace: openshift-user-workload-monitoring
    data:
      config.yaml: |
        prometheus:
          logLevel: debug
          retention: 15d
    ```

    The `user-workload-monitoring-config` object configures the components that monitor user-defined projects. Observe that the retention time is set to the recommended value of 15 days.

3.  Apply the configuration to create the `user-workload-monitoring-config` object.

    ```
    $ oc apply -f uwm-cm-conf.yaml
    ```

4.  Define another `ConfigMap` object in a YAML file called `uwm-cm-enable.yaml` with the following contents:

    ```
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: cluster-monitoring-config
      namespace: openshift-monitoring
    data:
      config.yaml: |
        enableUserWorkload: true
    ```

    The `cluster-monitoring-config` object enables monitoring for user-defined projects.

5.  Apply the configuration to create the `cluster-monitoring-config` object.

    ```
    $ oc apply -f uwm-cm-enable.yaml
    ```

6.  Create `ServiceMonitor` and `PodMonitor` objects to monitor metrics in the service mesh control plane as follows:

    1.  Create an `istiod-monitor.yaml` YAML file with the following contents:

        ```
        apiVersion: monitoring.coreos.com/v1
        kind: ServiceMonitor
        metadata:
          name: istiod-monitor
          namespace: istio-system
        spec:
          targetLabels:
          - app
          selector:
            matchLabels:
              istio: pilot
          endpoints:
          - port: http-monitoring
            interval: 30s
        ```

    2.  Deploy the `ServiceMonitor` CR in the specified `istio-system` namespace.

        ```
        $ oc apply -f istiod-monitor.yaml
        ```

        You see the following output:

        ```
        servicemonitor.monitoring.coreos.com/istiod-monitor created
        ```

    3.  Create an `istio-proxies-monitor.yaml` YAML file with the following contents:

        ```
        apiVersion: monitoring.coreos.com/v1
        kind: PodMonitor
        metadata:
          name: istio-proxies-monitor
          namespace: istio-system
        spec:
          selector:
            matchExpressions:
            - key: istio-prometheus-ignore
              operator: DoesNotExist
          podMetricsEndpoints:
          - path: /stats/prometheus
            interval: 30s
        ```

    4.  Deploy the `PodMonitor` CR in the specified `istio-system` namespace.

        ```
        $ oc apply -f istio-proxies-monitor.yaml
        ```

        You see the following output:

        ```
        podmonitor.monitoring.coreos.com/istio-proxies-monitor created
        ```
