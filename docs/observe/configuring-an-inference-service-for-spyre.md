---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure an inference service for Spyre {#configuring-inference-service-for-spyre}

If you are deploying a model using a hardware profile that relies on Spyre schedulers, you must manually edit the `InferenceService` YAML after deployment to add the required scheduler name and tolerations.

## Prerequisites

-   You have read the [Spyre Operator for IBM Z](https://www.ibm.com/docs/en/rhocp-ibm-z?topic=spyre-operator-z-linuxone-users-guide) documentation.
-   You have deployed a model on OpenShift by using vLLM ServingRuntime:
    -   For X86 deployments, you have used the **vLLM Spyre AI Accelerator ServingRuntime for KServe** runtime.
    -   For IBM Power \(ppc64le\) deployments, you have used the **vLLM Spyre ppc64le ServingRuntime for KServe** runtime.
    -   For IBM Z \(s390x\) deployments, you have used the **vLLM Spyre s390x ServingRuntime for KServe** runtime.
-   You have privileges to edit resources in the project where the model is deployed.

## About this task

This step is necessary because the user interface does not currently provide an option to specify a custom scheduler.

!!! important
    Support for IBM Spyre AI Accelerators on x86 is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  Log in to the OpenShift console.

2.  From the perspective dropdown menu, select **Administrator**.

3.  From the **Project** dropdown menu, select the project where your model is deployed.

4.  Navigate to **Home** &gt; **Search**.

5.  From the **Resources** dropdown menu, select `InferenceService`.

6.  Click the name of the `InferenceService` resource associated with your model.

7.  Select the **YAML** tab.

    !!! important
        If you are deploying to IBM Z \(s390x\) note the following platform-specific requirements:

        -   IBM Z only supports continuous batching for this runtime. Ensure that you add the following runtime arguments in the `args` section:
            -   `--max_model_len`
            -   `--max-num-seqs=4`
            -   `--tensor-parallel-size`.
        -   To use prebuilt model caches for OpenShift AI Inference Server 3.2.5 images, ensure that you add the following runtime arguments in the `args` section:
            -   `--max_model_len=32768`
            -   `--max-num-seqs=32`
            -   `--tensor-parallel-size=4`
        -   The toleration key differs for the following platforms:
            -   For x86 nodes, use the toleration key `ibm.com/spyre_pf`.
            -   For IBM Z \(s390x\), only Virtual Function \(VF\) mode is supported for IBM Spyre devices. Therefore, use the VF toleration key for IBM Z: `ibm.com/spyre_vf`.

8.  Edit the `spec.predictor` section to add the `schedulerName` and `tolerations` fields as shown in the following examples:

    -   Example YAML code for the vLLM IBM Spyre AI Accelerator ServingRuntime on x86 platforms:

        ```yaml
        apiVersion: serving.kserve.io/v1beta1
        kind: InferenceService
        spec:
          predictor:
            schedulerName: spyre-scheduler
            tolerations:
            - effect: NoSchedule
              key: ibm.com/spyre_pf
              operator: Exists
        ```

    -   Example YAML code for the vLLM IBM Spyre s390x ServingRuntime on IBM Z s390x platforms:

        ```yaml
        apiVersion: serving.kserve.io/v1beta1
        kind: InferenceService
        spec:
          predictor:
            # Continuous batching arguments required for IBM Z
            containers:
            - name: kserve-container
              args:
              - "--max_model_len=2048"
              - "--max-num-seqs=4"
              - "--tensor-parallel-size=1"
              # other container args and image config as required
            schedulerName: spyre-scheduler
            tolerations:
            - effect: NoSchedule
              key: ibm.com/spyre_vf
              operator: Exists
        ```

9.  Click **Save**.


## Verification

After you save the YAML, the existing pod for the model is terminated and a new pod is created.

1.  Navigate to **Workloads** &gt; **Pods**.
2.  Click the new pod for your model to view its details.
3.  On the **Details** page, verify that the pod is running on a Spyre node by checking the **Node** information.
