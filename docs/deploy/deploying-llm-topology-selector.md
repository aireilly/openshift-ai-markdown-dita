---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy models with the llm-d topology selector {#deploying-llm-topology-selector}

You can deploy large language models through the OpenShift AI dashboard using the llm-d topology selector to choose validated deployment patterns for single-node, multi-node data-parallel, or prefill/decode disaggregate topologies.

## Prerequisites

-   You have installed OpenShift AI and enabled the model serving platform.
-   An administrator has enabled the `llmdTemplates` feature flag in the `OdhDashboardConfig` resource.
-   You have logged in to OpenShift AI as a user with the appropriate role to deploy models, for example, a data scientist or administrator.
-   You have created a data science project.
-   You have stored your model in an S3-compatible object storage bucket, a persistent volume claim, or an OCI registry.
-   You have obtained the S3 bucket URI, PVC name, or OCI image reference for your model.
-   For non-single-node topologies: An administrator has created the required `LLMInferenceServiceConfig` resources for the topology you want to deploy. The single-node topology is available by default without administrator configuration.

## About this task

The model serving wizard guides you through selecting a deployment topology, configuring hardware resources, and optionally applying advanced routing configurations. This Technology Preview feature simplifies LLM deployment by providing pre-configured topology templates without requiring manual YAML editing.

## Procedure

1.  In the OpenShift AI dashboard, click **Data Science Projects**.

2.  Click the name of the project where you want to deploy your model.

3.  Click the **Models** tab.

4.  Click **Deploy model**.

5.  In the **Deploy model** dialog, configure the basic model details:

    1.  In the **Model name** field, enter a name for your deployed model.

    2.  From the **Model type** field, select **Generative AI**.

    3.  From the **Model server size** list, select a size based on your expected load.

    4.  Click **Deploy**.

6.  On the **Model deployment** page, from the **Deployment method** field, select **Distributed inference with llm-d**.

7.  Select your deployment topology from the radio button options:

    The **Topology type** determines how the inference workload is mapped to underlying GPUs, networking, and node resources. Each option is optimized for different model sizes and traffic patterns:

    1.  **Single-node**: Select this if your model and its Key-Value \(KV\) cache fit within the GPUs of a single machine. This provides standard, unified serving for basic workloads. This option includes a built-in default configuration and is always available.

    2.  **Multi-node data-parallel**: Select this to maximize concurrent request throughput \(QPS\). This replicates your model across multiple independent nodes to handle high volumes of user traffic. This option is disabled if no administrator-created configurations exist for this topology.

    3.  **Single-node prefill/decode disaggregate**: Select this to optimize long-context or prefill-heavy workloads such as RAG. This isolates heavy prompt processing and token generation onto separate GPUs within one machine, preventing massive inputs from stalling ongoing generation. This option is disabled if no administrator-created configurations exist for this topology.

    4.  **Multi-node data-parallel prefill/decode disaggregate**: Select this to maximize concurrent throughput for heavily prefill-skewed workloads. This replicates a disaggregated prefill/decode architecture across multiple nodes, combining the high-traffic capacity of data parallelism with the stutter-free performance of P/D isolation. Requires high-bandwidth RDMA networking such as InfiniBand or RoCE for efficient cross-node KV cache transfer. This option is disabled if no administrator-created configurations exist for this topology.

        !!! note
            If a topology option appears disabled with a tooltip indicating that it needs to be requested by an administrator, contact your OpenShift AI administrator to create the required `LLMInferenceServiceConfig` topology template.

8.  From the **Topology configuration** list, select a configuration that matches your cluster resources and model requirements.

    This is a required field marked with an asterisk. The list displays only configurations that match your selected topology type. For single-node topology, a built-in "single-node-default" option is always available.

9.  If you selected **Single-node** topology, configure the hardware profile:

    The **Hardware profile** section is only visible for single-node deployments. For multi-node or disaggregate topologies, resource allocation is handled by the topology configuration itself and this section is hidden.

    1.  Expand the **Hardware profile** section.

    2.  From the **Hardware profile** list, select an accelerator profile that matches your model requirements. For example, select **NVIDIA A100 80GB** for models requiring 40-80 GB GPU memory.

    3.  In the **Number of GPUs** field, specify how many GPUs to allocate to your model. The default is 1.

10. Configure the model location:

    1.  In the **Model location** section, select your storage type: **S3**, **PVC**, or **OCI image**.

    2.  Enter the connection details:

        <div>

        -   For S3: Enter the bucket path, region, and select your S3 data connection.
        -   For PVC: Select the persistent volume claim containing your model files.
        -   For OCI image: Enter the image reference, for example, `registry.example.com/myorg/mymodel:v1.0`.

        </div>
11. Optional: Configure advanced routing:

    1.  Click **Advanced routing** to expand the routing options.

        By default, **Default optimized routing** is pre-selected, which means the LLM-D controller uses built-in defaults.

    2.  If you need a specific routing pattern, select an administrator-created routing configuration from the **Router configuration** list.

        The list displays only router configurations that are compatible with your selected deployment topology based on the `opendatahub.io/supported-topologies` annotation.

    3.  If you want KV cache-aware scheduling or intelligent request gateway routing, select the appropriate router configuration.

12. Click **Create**.


## Verification

1.  On the **Models** tab of your project, verify that your deployed model appears in the list with a status of **Ready**.
2.  Wait for the model server pods to be created and reach running state. This might take several minutes depending on the model size and cluster resources.
3.  After the status changes to **Ready**, click the model name to view deployment details.
4.  Copy the inference endpoint URL from the **Inference endpoint** field.
5.  Test the inference endpoint by sending a request using the endpoint URL and your authentication token.

    ```bash
    curl -k -H "Authorization: Bearer $TOKEN" \
      https://MODEL_ENDPOINT/v1/models/MODEL_NAME:predict \
      -d '{"inputs": [{"query": "What is the capital of France?"}]}'
    ```

    Replace `MODEL_ENDPOINT` with your inference endpoint URL, `MODEL_NAME` with your model name, and `$TOKEN` with your bearer token.

6.  Verify that you receive a response with predictions from your model.

## Troubleshooting {.section .tasktroubleshooting}

Model deployment stuck in "Pending" or "Loading" status
:   Check the model server pod logs for errors related to model loading or resource allocation. Verify that your S3 credentials are correct and the model files exist at the specified location. For non-single-node topologies, confirm that the `LLMInferenceServiceConfig` resource exists and has the correct `opendatahub.io/config-type` label.

Topology option is disabled in the wizard
:   Contact your administrator to create the required `LLMInferenceServiceConfig` template for the disabled topology type. Administrators can create topology configs from **Settings** &gt; **llm-d topology configurations**.

Inference requests return 404 or 503 errors
:   Verify that the model status is **Ready** before sending inference requests. Check the model server logs for errors during model initialization. Confirm that your bearer token is valid and has not expired.

Hardware profile section does not appear
:   Hardware profile selection is only available for single-node topology deployments. If you selected a different topology, hardware allocation is defined in the `LLMInferenceServiceConfig` resource created by administrators.

## Additional resources

-   [LLM deployment topology patterns](llm-deployment-topology-patterns.md)
-   [Hardware requirements for LLM deployment topologies](llm-d-topology-hardware-requirements.md)
-   [Router configurations and supported topologies](router-configs-and-supported-topologies.md)
-   [Managing topology configuration templates](managing-topology-configs.md)
