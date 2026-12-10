---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure advanced routing for deployed models {#configuring-advanced-routing}

You can apply router configurations to your deployed models to enable KV cache-aware scheduling, intelligent request gateway routing, and other advanced inference optimizations.

## Prerequisites

-   You have started the model deployment workflow and selected a deployment topology.
-   Your administrator has created one or more router `LLMInferenceServiceConfig` resources compatible with your selected topology.

## About this task

Router configurations are optional enhancements that improve inference performance for production workloads. The dashboard displays only router configurations that are compatible with your selected topology type.

## Procedure

1.  In the model deployment wizard, after selecting your deployment topology and configuring model storage, click **Advanced routing** to expand the routing options section.

    By default, **Default optimized routing** is pre-selected, which means the LLM-D controller uses built-in defaults.

2.  Review the list of available router configurations.

    The dashboard displays only router configurations where the `opendatahub.io/supported-topologies` annotation includes your selected topology type.

3.  To apply a specific router configuration, select a router configuration appropriate for your workload requirements:

    1.  If you need KV cache-aware scheduling to reduce redundant computation for similar prompts, select a router config with `kvCacheAware: true`.

    2.  If you need intelligent load balancing across model replicas, select a router config with a scheduling policy such as `least-loaded` or `round-robin`.

    3.  If you do not need advanced routing capabilities, keep the default **Default optimized routing** selection.

4.  Continue with the model deployment workflow by clicking **Create**.


## Verification

After deploying your model with a router configuration:

1.  On the **Models** tab of your project, click your deployed model name to view details.
2.  Verify that the model deployment includes the router configuration in its generated `LLMInferenceService` resource. You can view the generated resource by accessing the model details page and checking the YAML representation.
3.  Confirm that the `spec.baseRefs` array includes your selected router configuration after the topology preset config:

    ```yaml
    spec:
      baseRefs:
        - name: config-llm-template         # Topology preset
          namespace: kserve-system
        - name: kv-cache-router-config      # Your selected router
          namespace: default
    ```

4.  Send test inference requests to verify that the router is functioning correctly:

    ```bash
    curl -k -H "Authorization: Bearer $TOKEN" \
      https://MODEL_ENDPOINT/v1/models/MODEL_NAME:predict \
      -d '{"inputs": [{"query": "What is machine learning?"}]}'
    ```

5.  Monitor the model server logs to observe router behavior, such as request routing decisions or KV cache utilization.

## Troubleshooting {.section .tasktroubleshooting}

No router configurations appear in the advanced routing section
:   Verify that your administrator has created router `LLMInferenceServiceConfig` resources with the `opendatahub.io/config-type: router` label. Check that at least one router config includes your selected topology type in its `supported-topologies` annotation. For example, if you selected **Multi-node data-parallel** topology, the router config must include `"multi-node-data-parallel"` in its annotation.

Router configuration appears in the list but does not apply to deployment
:   Verify that you selected the router configuration before clicking **Create**. If you expanded the advanced routing section but did not select a router from the list, no router is applied.

Model deployment fails after selecting router configuration
:   Check the model server pod logs for errors related to router initialization or configuration conflicts. Verify that the router configuration resource exists in the expected namespace. Ensure the router config does not conflict with required fields in the topology preset config.

## Additional resources

-   [Router configurations and supported topologies](router-configs-and-supported-topologies.md)
-   [Managing router configurations](managing-router-configs.md)
