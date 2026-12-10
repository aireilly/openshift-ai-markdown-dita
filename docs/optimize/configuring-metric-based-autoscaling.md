---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure metrics-based autoscaling {#configuring-metrics-based-autoscaling}

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the CMA operator on your cluster. For more information, see [Installing the custom metrics autoscaler](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/nodes/automatically-scaling-pods-with-the-custom-metrics-autoscaler-operator#nodes-cma-autoscaling-custom-install).
-   You have installed the cert-manager Operator in OpenShift by using the web console as described in [Installing the cert-manager Operator for Red Hat OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/security_and_compliance/cert-manager-operator-for-red-hat-openshift#installing-the-cert-manager-operator-for-red-hat-openshift).

    !!! note
        -   You must configure the `KedaController` resource after installing the CMA operator.
        -   The `odh-controller` automatically creates the `TriggerAuthentication`, `ServiceAccount`, `Role`, `RoleBinding`, and `Secret` resources to allow CMA access to OpenShift Monitoring metrics.

-   You have enabled User Workload Monitoring \(UWM\) for your cluster. For more information, see [Configuring user workload monitoring](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/monitoring/configuring-user-workload-monitoring).
-   You have deployed a model on the model serving platform.

## About this task

!!! important
    Metrics-based autoscaling is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Knative-based autoscaling is not available in KServe RawDeployment mode. However, you can enable metrics-based autoscaling for an inference service in this mode. Metrics-based autoscaling helps you efficiently manage accelerator resources, lower operational costs, and ensure that your inference services meet performance requirements.

!!! important
    Metrics-based autoscaling with KEDA and HPA does not apply to canary Deployments. If your InferenceService has an active canary rollout, autoscaling applies only to the stable Deployment. Canary Deployments use a fixed replica count. For more information, see [Known limitations for canary rollout in RawDeployment mode](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models#known-limitations-for-canary-rollout_rhoai-user).

To set up autoscaling for your inference service in KServe RawDeployment mode, install and configure the OpenShift Custom Metrics Autoscaler \(CMA\), which is based on Kubernetes Event-driven Autoscaling \(KEDA\). You can then use various model runtime metrics available in OpenShift Monitoring to trigger autoscaling of your inference service, such as KVCache utilization, Time to First Token \(TTFT\), and Concurrency.

## Procedure

1.  Log in to the OpenShift console as a cluster administrator.

2.  In the **Administrator** perspective, click **Home** → **Search**.

3.  Select the project where you have deployed your model.

4.  From the **Resources** dropdown menu, select **InferenceService**.

5.  Click the `InferenceService` for your deployed model and then click **YAML**.

6.  Under `spec.predictor`, define a metric-based autoscaling policy similar to the following example:

    ```yaml
    kind: InferenceService
    metadata:
      name: my-inference-service
      namespace: my-namespace
      annotations:
        serving.kserve.io/autoscalerClass: keda
    spec:
      predictor:
        minReplicas: 1
        maxReplicas: 5
        autoscaling:
          metrics:
            - type: External
              external:
                metric:
                  backend: "prometheus"
                  serverAddress: "https://thanos-querier.openshift-monitoring.svc:9092"
                  query: vllm:num_requests_waiting
              authenticationRef:
                name: inference-prometheus-auth
              authModes: bearer
              target:
                type: Value
                value: 2
    ```

    The example configuration sets up the inference service to autoscale between 1 and 5 replicas based on the number of requests waiting to be processed, as indicated by the `vllm:num_requests_waiting` metric.

7.  Click **Save**.


## Verification

-   Confirm that the KEDA `ScaledObject` resource is created:

    ```console
    oc get scaledobject -n <namespace>
    ```
