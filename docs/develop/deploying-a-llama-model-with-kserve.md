---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a Llama model with KServe {#Deploying-a-llama-model-with-kserve}

To use OGX and retrieval-augmented generation \(RAG\) workloads in OpenShift AI, you must deploy a Llama model with a vLLM model server and configure KServe in KServe RawDeployment mode.

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have logged in to Red Hat OpenShift AI.
-   You have cluster administrator privileges for your OpenShift cluster.
-   You have activated the OGX Operator.
-   You have installed KServe.
-   You have enabled the model serving platform. For more information about enabling the model serving platform, see [Enabling the model serving platform](../deploy/enabling-the-model-serving-platform.md).
-   You can access the model serving platform in the dashboard configuration. For more information about setting dashboard configuration options, see [Customizing the dashboard](../configure/customizing-the-dashboard.md).
-   You have enabled GPU support in OpenShift AI, including installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enabling NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have created a project.
-   The vLLM serving runtime is installed and available in your environment.
-   You have created a storage connection for your model that contains a `URI - v1` connection type. This storage connection must define the location of your Llama 3.2 model artifacts. For example, `oci://quay.io/redhat-ai-services/modelcar-catalog:llama-3.2-3b-instruct`. For more information about creating storage connections, see [Adding a connection to your project](adding-a-connection-to-your-project.md).

!!! important
    These steps are only supported in OpenShift AI versions 2.19 and later.

## About this task

!!! important
    When deploying models using **KServe on IBM Power \(`ppc64le`\)**, ensure that you use only supported parameters for the model configuration.

    **Half \(FP16\)** precision is not currently supported on this architecture. Attempting to use FP16 may result in a `NotImplementedError: "rotary_embedding_impl" not implemented for 'Half'` error.

## Procedure

1.  In the OpenShift AI dashboard, navigate to the project details page and click the **Deployments** tab.

2.  In the **Model serving platform** tile, click **Select model**.

3.  Click the **Deploy model** button.

    The **Deploy model** dialog opens.

4.  Configure the deployment properties for your model:

    1.  In the **Model deployment name** field, enter a unique name for your deployment.

    2.  In the **Serving runtime** field, select `vLLM NVIDIA GPU serving runtime for KServe` from the drop-down list.

    3.  In the **Deployment mode** field, select **KServe RawDeployment** from the drop-down list.

    4.  Set **Number of model server replicas to deploy** to `1`.

    5.  In the **Model server size** field, select `Custom` from the drop-down list.

        <div>

        -   Set **CPUs requested** to `1 core`.
        -   Set **Memory requested** to `10 GiB`.
        -   Set **CPU limit** to `2 core`.
        -   Set **Memory limit** to `14 GiB`.
        -   Set **Accelerator** to `NVIDIA GPUs`.
        -   Set **Accelerator count** to `1`.

        </div>
    6.  From the **Connection type**, select a relevant data connection from the drop-down list.

5.  In the **Additional serving runtime arguments** field, specify the following recommended arguments:

    ```shell
    --dtype=half
    --max-model-len=20000
    --gpu-memory-utilization=0.95
    --enable-chunked-prefill
    --enable-auto-tool-choice
    --tool-call-parser=llama3_json
    --chat-template=/app/data/template/tool_chat_template_llama3.2_json.jinja
    ```

    1.  Click **Deploy**.

        !!! note
            Model deployment can take several minutes, especially for the first model that is deployed on the cluster. Initial deployment may take more than 10 minutes while the relevant images download.


## Verification

1.  Verify that the `kserve-controller-manager` and `odh-model-controller` pods are running:
    1.  Open a new terminal window.
    2.  Log in to your OpenShift cluster from the CLI:
    3.  In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**.
    4.  After you have logged in, click **Display token**.
    5.  Copy the **Log in with this token** command and paste it in the OpenShift CLI \(`oc`\).

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

    6.  Enter the following command to verify that the `kserve-controller-manager` and `odh-model-controller` pods are running:

        ```terminal
        $ oc get pods -n redhat-ods-applications | grep -E 'kserve-controller-manager|odh-model-controller'
        ```

    7.  Confirm that you see output similar to the following example:

        ```
        kserve-controller-manager-7c865c9c9f-xyz12   1/1     Running   0          4m21s
        odh-model-controller-7b7d5fd9cc-wxy34        1/1     Running   0          3m55s
        ```

    8.  If you do not see either of the `kserve-controller-manager` and `odh-model-controller` pods, there could be a problem with your deployment. In addition, if the pods appear in the list, but their `Status` is not set to `Running`, check the pod logs for errors:

        ```terminal
        $ oc logs <pod-name> -n redhat-ods-applications
        ```

    9.  Check the status of the inference service:

        ```terminal
        $ oc get inferenceservice -n ogx
        $ oc get pods -n <project name> | grep llama
        ```

        -   The deployment automatically creates the following resources:
            -   A `ServingRuntime` resource.
            -   An `InferenceService` resource, a `Deployment`, a pod, and a service pointing to the pod.
        -   Verify that the server is running. For example:

            ```terminal
            $ oc logs llama-32-3b-instruct-predictor-77f6574f76-8nl4r  -n <project name>
            ```

            Check for output similar to the following example log:

            ```log
            INFO     2025-05-15 11:23:52,750 __main__:498 server: Listening on ['::', '0.0.0.0']:8321
            INFO:     Started server process [1]
            INFO:     Waiting for application startup.
            INFO     2025-05-15 11:23:52,765 __main__:151 server: Starting up
            INFO:     Application startup complete.
            INFO:     Uvicorn running on http://['::', '0.0.0.0']:8321 (Press CTRL+C to quit)
            ```

        -   The deployed model displays in the **Deployments** tab on the project details page for the project it was deployed under.
2.  If you see a `ConvertTritonGPUToLLVM` error in the pod logs when querying the `/v1/chat/completions` API, and the vLLM server restarts or returns a `500 Internal Server` error, apply the following workaround:

    Before deploying the model, remove the `--enable-chunked-prefill` argument from the **Additional serving runtime arguments** field in the deployment dialog.

    The error is displayed similar to the following:

    ```log
    /opt/vllm/lib64/python3.12/site-packages/vllm/attention/ops/prefix_prefill.py:36:0: error: Failures have been detected while processing an MLIR pass pipeline
    /opt/vllm/lib64/python3.12/site-packages/vllm/attention/ops/prefix_prefill.py:36:0: note: Pipeline failed while executing [`ConvertTritonGPUToLLVM` on 'builtin.module' operation]: reproducer generated at `std::errs, please share the reproducer above with Triton project.`
    INFO:     10.129.2.8:0 - "POST /v1/chat/completions HTTP/1.1" 500 Internal Server Error
    ```
