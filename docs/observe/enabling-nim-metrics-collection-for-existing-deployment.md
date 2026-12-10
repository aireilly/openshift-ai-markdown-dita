---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable metrics collection for an existing NIM deployment {#enabling-nim-metrics-collection-for-existing-deployment}

To enable metrics collection for your existing NIM deployment, you must manually add the Prometheus endpoint and port annotations to the `InferenceService` of your deployment.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have an existing NIM deployment in OpenShift AI.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI \(`oc`\).

2.  Confirm the name of the `InferenceService` associated with your NIM deployment:

    ```
    oc get inferenceservice -n <namespace>
    ```

    Replace `<namespace>` with the namespace of the project where your NIM model is deployed.

3.  Check if there is an existing `spec.predictor.annotations` section in the `InferenceService` configuration:

    ```
    oc get inferenceservice -n <namespace> <inferenceservice-name> -o json | jq '.spec.predictor.annotations'
    ```

    Replace &lt;inferenceservice-name&gt; with the name of the `InferenceService` from the previous step.

4.  Perform one of the following actions:

    1.  If the `spec.predictor.annotations` section does not exist in the configuration, add the section and required annotations:

        ```
        oc patch inferenceservice -n <namespace> <inference-name> --type json --patch \
         '[{"op": "add", "path": "/spec/predictor/annotations", "value": {"prometheus.io/path": "/metrics", "prometheus.io/port": "8000"}}]'
        ```

        The annotation that you added is displayed in the output:

        ```
        inferenceservice.serving.kserve.io/nim-serving-runtime patched
        ```

    2.  If there is an existing `spec.predictor.annotations` section, add the Prometheus annotations to the section:

        ```
        oc patch inferenceservice -n <namespace> <inference-service-name> --type json --patch \
         '[{"op": "add", "path": "/spec/predictor/annotations/prometheus.io~1path", "value": "/metrics"},
         {"op": "add", "path": "/spec/predictor/annotations/prometheus.io~1port", "value": "8000"}]'
        ```

        The annotations that you added is displayed in the output:

        ```
        inferenceservice.serving.kserve.io/nim-serving-runtime patched
        ```


## Verification

-   Confirm that the annotations have been added to the `InferenceService`.

    ```
    oc get inferenceservice -n <namespace> <inferenceservice-name> -o json | jq '.spec.predictor.annotations'
    ```

    You see the annotation that you added in the output:

    ```
    {
      "prometheus.io/path": "/metrics",
      "prometheus.io/port": "8000"
    }
    ```
