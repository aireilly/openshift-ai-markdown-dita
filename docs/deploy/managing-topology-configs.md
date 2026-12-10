---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage topology configuration templates {#managing-topology-configs}

You can create and manage `LLMInferenceServiceConfig` topology templates that define deployment patterns for large language models. These configurations enable users to select validated topology options when deploying models through the dashboard wizard.

## Prerequisites

-   You have logged in to OpenShift AI with administrator privileges.
-   You have installed the model serving platform.
-   You have enabled the `llmdTemplates` feature flag in the `OdhDashboardConfig` resource.
-   You understand the four LLM deployment topology patterns and their hardware requirements.

## About this task

Topology configurations define resource allocation, scheduling behavior, and component distribution for four deployment patterns: single-node, multi-node data-parallel, single-node prefill/decode disaggregate, and multi-node prefill/decode disaggregate.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings**.

2.  Click **llm-d topology configurations**.

    The **llm-d topology configurations** page displays a table with the following columns:

    -   **Name**: The configuration name.
    -   **Topology type**: The deployment pattern \(single-node, multi-node data-parallel, single-node prefill/decode disaggregate, or multi-node prefill/decode disaggregate\).
    -   **Enabled**: Whether the configuration is available for users to select when deploying models.
    -   **Pre-installed**: Whether the configuration is shipped by KServe as a built-in default.
    -   **Actions**: Options to duplicate or delete the configuration.
3.  To create a new topology configuration:

    1.  Click **Add**.

    2.  From the **Topology type** list, select the deployment pattern you want to configure:

        <div>

        -   **Single-node**: For models deployed on 1-2 GPUs within a single pod
        -   **Multi-node data-parallel**: For distributed inference with request-level parallelism across workers
        -   **Single-node prefill/decode**: For latency-optimized deployments with phase separation on a single node
        -   **Multi-node prefill/decode**: For large-scale distributed disaggregated inference

        </div>
    3.  Select a source for your configuration:

        <div>

        -   **Start from sample**: Use a pre-populated template with sensible defaults for the selected topology type.
        -   **Upload file**: Upload an existing YAML configuration file from your local system.
        -   **Start from scratch**: Create a new configuration using an empty YAML editor.

        </div>
    4.  Provide a name and optional description for the configuration.

    5.  Review or modify the YAML configuration as needed.

    6.  Click **Create**.

4.  When editing the YAML configuration, verify the following settings:

    1.  Ensure that the `metadata.labels.opendatahub.io/config-type` field matches your selected topology type:

        <div>

        -   `workload-single-node`
        -   `workload-multi-node-data-parallel`
        -   `workload-single-node-pd`
        -   `workload-multi-node-data-parallel-pd`

        </div>
    2.  Adjust resource requests and limits in `spec.container.resources` to match your available GPU and memory capacity.

    3.  For multi-node topologies, configure the worker pool settings in `spec.workers` to define the number of worker replicas and their resource allocation.

    4.  For prefill/decode disaggregate topologies, ensure `spec.scheduler.replicas` is set to 1 or greater. The scheduler component is required for KV cache-aware request routing.

        If the configuration includes validation errors, the dashboard displays an error message from the KServe webhook. Common errors include:

        <div>

        -   `baseRefs field is forbidden in LLMInferenceServiceConfig`: Remove the `spec.baseRefs` field. Only `LLMInferenceService` resources can include baseRefs.
        -   `scheduler replicas must be greater than 0`: Set `spec.scheduler.replicas` to at least 1 for prefill/decode topologies.

        </div>

## Verification

1.  On the **llm-d topology configurations** page, verify that your new configuration appears in the list.
2.  Navigate to **Data Science Projects**, select a project, and click **Deploy model**.
3.  In the model deployment wizard, select **Generative AI** or **Distributed inference with llm-d** from the **Model framework** list.
4.  On the **Model deployment** page, verify that the topology corresponding to your new configuration is now enabled and selectable.
5.  If you created a multi-node data-parallel configuration, verify that the **Multi-node data-parallel** option is enabled.
6.  If you created a prefill/decode disaggregate configuration, verify that the corresponding P/D topology option is enabled.

## Additional resources

-   [LLM deployment topology patterns](llm-deployment-topology-patterns.md)
-   [Managing existing topology configuration](managing-existing-topology-configs.md)
-   [Troubleshoot topology configuration](troubleshoot-topology-configs.md)
