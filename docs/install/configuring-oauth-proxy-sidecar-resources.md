---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure OAuth proxy sidecar resources for KServe {#configuring-oauth-proxy-sidecar-resources}

To prevent out-of-memory conditions when deploying large language models \(LLMs\), customize the CPU and memory resource requests and limits for the OAuth proxy sidecar container in KServe inference service pods.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   The Red Hat OpenShift AI Operator is installed.
-   A `DataScienceCluster` CR exists with the KServe component in Managed state.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

Edit the DataScienceCluster custom resource \(CR\) to keep the KServe component in Managed state and preserve Operator reconciliation, avoiding the need to manually edit the inferenceservice-config ConfigMap.

!!! important
    This update affects running services and will rollout every inference service with authentication enabled.

## Procedure

1.  Edit the `DataScienceCluster` CR to add custom OAuth proxy sidecar resource values.

    ```terminal
    $ oc edit DataScienceCluster default-dsc
    ```

2.  In the `spec.components.kserve` section, add the `oauthProxy.resources` field with the values that you need.

    The following example increases the memory limit to `512Mi` and the memory request to `256Mi`:

    ```yaml
    apiVersion: datasciencecluster.opendatahub.io/v2
    kind: DataScienceCluster
    metadata:
      name: default-dsc
    spec:
      components:
        kserve:
          managementState: "Managed"
          oauthProxy:
            resources:
              requests:
                memory: "256Mi"
                cpu: "200m"
              limits:
                memory: "512Mi"
                cpu: "500m"
    ```

    where:

    `oauthProxy`
    :   Optional. Specifies the OAuth proxy sidecar configuration for KServe inference services. If you omit the `oauthProxy` block entirely, all Operator default values are preserved. If the field is absent from older `DataScienceCluster` configurations, the Operator skips the override to maintain backward compatibility.

    `resources.requests.memory`
    :   Specifies the minimum memory allocated to the sidecar container. The default is `64Mi`.

    `resources.requests.cpu`
    :   Specifies the minimum CPU allocated to the sidecar container. The default is `100m`.

    `resources.limits.memory`
    :   Specifies the maximum memory that the sidecar container can use. The default is `128Mi`. Increase this value if the sidecar container runs out of memory.

    `resources.limits.cpu`
    :   Specifies the maximum CPU that the sidecar container can use. The default is `200m`.

        !!! note
            Only fields that you explicitly set override the defaults. For example, specifying only `limits.memory` changes only the memory limit while preserving the default values for `requests.memory`, `requests.cpu`, and `limits.cpu`.

        !!! important
            Resource quantities must use valid Kubernetes resource formats, for example `64Mi`, `1Gi`, `100m`, or `200m`. The API server rejects invalid values such as non-parseable strings.

3.  Save and close the editor.

    The Operator applies the overrides to the `inferenceservice-config` ConfigMap and automatically triggers a rollout of the `kserve-controller-manager` deployment. Existing `InferenceService` pods are rolled out with the updated resource configuration.


## Verification

1.  Verify that the updated values are applied to the `inferenceservice-config` ConfigMap.

    ```terminal
    $ oc get configmap inferenceservice-config -n redhat-ods-applications -o jsonpath='{.data.oauthProxy}' | python3 -m json.tool
    ```

    The output shows the updated resource values:

    ```json
    {
        "image": "<operator-managed-image>",
        "memoryRequest": "256Mi",
        "memoryLimit": "512Mi",
        "cpuRequest": "100m",
        "cpuLimit": "200m"
    }
    ```

2.  Confirm that the `kserve-controller-manager` deployment was rolled out.

    ```terminal
    $ oc rollout status deployment/kserve-controller-manager -n redhat-ods-applications
    ```

    The output confirms a successful rollout:

    ```terminal
    deployment "kserve-controller-manager" successfully rolled out
    ```

3.  Verify that new `InferenceService` pods pick up the updated sidecar resource configuration by restarting a pod or deploying a new `InferenceService` pod and inspecting the sidecar container resources.

    !!! note
        This step requires at least one `InferenceService` pod running in the target namespace. If no `InferenceService` is deployed, the command produces empty output.

    In the following command, replace `<your_namespace>` with the namespace where your `InferenceService` is deployed, for example, a data science project namespace:

    ```terminal
    $ oc get pods -l serving.kserve.io/inferenceservice -n <your_namespace> -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{range .spec.containers[*]}  {.name}: memory={.resources.limits.memory}{"\n"}{end}{end}'
    ```

    The output shows the sidecar container resource allocations for each `InferenceService` pod:

    ```terminal
    my-model-predictor-00001-abcde
      kserve-container: memory=4Gi
      oauth-proxy: memory=512Mi
    ```
