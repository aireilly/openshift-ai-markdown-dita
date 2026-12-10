---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a Grafana metrics dashboard {#deploying-a-grafana-metrics-dashboard}

You can deploy a Grafana metrics dashboard for User Workload Monitoring \(UWM\) to monitor performance and resource usage metrics for models deployed on the model serving platform.

## Prerequisites

-   You have cluster admin privileges for your OpenShift cluster.
-   A cluster admin has enabled user workload monitoring \(UWM\) for user-defined projects on your OpenShift cluster. For more information, see [Configuring monitoring for the model serving platform](configuring-monitoring-for-the-model-serving-platform.md).
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have created an overlay to deploy a Grafana instance, similar to [this example](https://github.com/rh-aiservices-bu/rhoai-uwm/tree/main/rhoai-uwm-grafana/overlays/rhoai-uwm-user-grafana-app).
    -   For vLLM deployments, see examples in [Monitoring Dashboards](https://docs.vllm.ai/en/latest/examples/observability/dashboards/).

        !!! note
            To view GPU metrics, you must enable the NVIDIA GPU monitoring dashboard as described in [Enabling the GPU monitoring dashboard](https://docs.nvidia.com/datacenter/cloud-native/openshift/24.9.2/enable-gpu-monitoring-dashboard.html). The GPU monitoring dashboard provides a comprehensive view of GPU utilization, memory usage, and other metrics for your GPU nodes.


## About this task

You can create a Kustomize overlay, similar to [this example](https://github.com/rh-aiservices-bu/rhoai-uwm/tree/main/rhoai-uwm-grafana/overlays/rhoai-uwm-user-grafana-app). Use the overlay to deploy preconfigured metrics dashboards for models deployed with OpenVino Model Server \(OVMS\) and vLLM.

## Procedure

1.  In a terminal window, log in to the OpenShift CLI \(`oc`\) as a cluster administrator.

2.  If you have not already created the overlay to install the Grafana operator and metrics dashboards, refer to the [RHOAI UWM repository](https://github.com/rh-aiservices-bu/rhoai-uwm/tree/main/rhoai-uwm-grafana/overlays/rhoai-uwm-user-grafana-app) to create it.

3.  Install the Grafana instance and metrics dashboards on your OpenShift cluster with the overlay that you created. Replace `<overlay-name>` with the name of your overlay.

    ```
    oc apply -k overlays/<overlay-name>
    ```

4.  Retrieve the URL of the Grafana instance. Replace `<namespace>` with the namespace that contains the Grafana instance.

    ```
    oc get route -n <namespace> grafana-route -o jsonpath='{.spec.host}'
    ```

5.  Use the URL to access the Grafana instance:

    ```
    grafana-<namespace>.apps.example-openshift.com
    ```


## Verification

-   You can access the preconfigured dashboards available for KServe, vLLM and OVMS on the Grafana instance.
