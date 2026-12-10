---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage router configurations {#managing-router-configs}

You can create and manage router `LLMInferenceServiceConfig` templates that provide advanced routing capabilities for LLM deployments, including KV cache-aware scheduling and intelligent request gateway routing.

## Prerequisites

-   You have logged in to OpenShift AI with administrator privileges.
-   You have installed the model serving platform.
-   You have enabled the `llmdTemplates` feature flag in the `OdhDashboardConfig` resource.
-   You understand LLM deployment topology patterns and how router configurations enhance inference performance.

## About this task

Router configurations are optional enhancements that users can select in the advanced routing section of the model deployment wizard. The dashboard filters router configurations based on topology compatibility defined by the `opendatahub.io/supported-topologies` annotation.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings**.

2.  Click **llm-d routing configurations**.

    The **llm-d routing configurations** page displays a table with the following columns:

    -   **Name**: The router configuration name.
    -   **Topology type**: The deployment patterns this router supports based on the `supported-topologies` annotation.
    -   **Enabled**: Whether the configuration is available for users to select when deploying models.
    -   **Actions**: Options to duplicate, enable, disable, or delete the configuration.
3.  To create a new router configuration:

    1.  Click **Add**.

    2.  From the **Topology type** list, select the deployment pattern this router configuration should support.

        !!! note
            The **Topology type** form field only allows you to select one topology. If you need to configure a router that supports multiple topologies, you must edit the `opendatahub.io/supported-topologies` annotation directly in the YAML editor after creating the configuration.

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

    1.  Ensure the `opendatahub.io/config-type` label is set to `router`:

        ```yaml
        metadata:
          name: kv-cache-router-single-node
          labels:
            opendatahub.io/config-type: router
        ```

    2.  Add the `opendatahub.io/supported-topologies` annotation to specify which deployment topologies this router configuration supports. The annotation value must be a JSON array of topology type strings:

        ```yaml
        metadata:
          annotations:
            opendatahub.io/supported-topologies: '["workload-single-node", "workload-multi-node-data-parallel"]'
        ```

        Valid topology type strings are:

        <div>

        -   `workload-single-node`
        -   `workload-multi-node-data-parallel`
        -   `workload-single-node-pd`
        -   `workload-multi-node-data-parallel-pd`

            !!! note
                The form fields above the YAML editor will overwrite the corresponding values in the YAML when you save. If you need to configure multiple supported topologies, you must edit the YAML directly because the topology type form field only allows one selection.

        </div>

    3.  Define the router component configuration in the `spec` section:

        For basic routing with intelligent load balancing:

        ```yaml
        spec:
          router:
            scheduler: {}  # Default intelligent routing
            route: {}      # Default HTTPRoute
            gateway: {}    # Default Gateway
        ```

        For advanced routing with KV cache-aware scheduling:

        ```yaml
        spec:
          router:
            scheduler:
              replicas: 1
              config:
                inline: |
                  plugins:
                    - name: prefix-cache-scorer
                      weight: 100
                    - name: queue-scorer
                      weight: 50
            route: {}
            gateway: {}
        ```

        The router configuration is created and becomes available in the model deployment wizard’s advanced routing section for users deploying models with compatible topologies.


## Verification

1.  On the **llm-d routing configurations** page, verify that your new router configuration appears in the list.
2.  Navigate to **Data Science Projects**, select a project, and click **Deploy model**.
3.  In the model deployment wizard, select a topology that matches one of the topology types in your router’s `supported-topologies` annotation.
4.  Expand the **Advanced routing** section.
5.  Verify that your router configuration appears in the **Router configuration** list.
6.  Select a different topology that is not included in the `supported-topologies` annotation.
7.  Expand the **Advanced routing** section and verify that your router configuration does not appear in the list for incompatible topologies.
