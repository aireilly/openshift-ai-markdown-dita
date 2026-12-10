---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure an inference service for Kueue {#configuring-an-inference-service-for-kueue}

To queue your inference service workloads and manage their resources, add the `kueue.x-k8s.io/queue-name` label to the service’s metadata.

## Prerequisites

-   You have permissions to edit resources in the project where the model is deployed.
-   As a cluster administrator, you have installed and activated the Red Hat build of Kueue Operator as described in [Configuring workload management with Kueue](../administer/configuring-workload-management-with-kueue.md).

## About this task

This label directs the workload to a specific `LocalQueue` for management and is required only if your project is enabled for Kueue. For more information, see [Managing workloads with Kueue](../administer/managing-workloads-with-kueue.md).

## Procedure

1.  Log in to the OpenShift console.

2.  In the Administrator perspective, navigate to your project and locate the `InferenceService` resource for your model.

3.  Click the name of the InferenceService to view its details.

4.  Select the **YAML** tab to open the editor.

5.  In the `metadata` section, add the `kueue.x-k8s.io/queue-name` label under `labels`. Replace &lt;local-queue-name&gt; with the name of your target `LocalQueue`.

    ```yaml
    apiVersion: serving.kserve.io/v1beta1
    kind: InferenceService
    metadata:
      name: <model-name>
      namespace: <project-namespace>
      labels:
        kueue.x-k8s.io/queue-name: <local-queue-name>
    ...
    ```

6.  Click **Save**.


## Verification

-   The workload is submitted to the `LocalQueue` specified in the `kueue.x-k8s.io/queue-name` label.
-   The workload starts when the required cluster resources are available and admitted by the queue.
-   Optional: To verify, run the following command and review the `Admitted Workloads` section:

    ```terminal
    $ oc describe localqueue <local-queue-name> -n <project-namespace>
    ```
