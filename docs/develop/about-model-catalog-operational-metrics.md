---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Operational model metrics in the model catalog {#about-model-catalog-operational-metrics}

Validated models in the OpenShift AI model catalog include operational metrics that help you evaluate whether a model fits your deployment infrastructure before you commit to registering or deploying it.

Use them to match models to your available hardware without consulting engineering teams separately.

The model catalog displays four operational metrics for validated models:

-   Cold start load time
-   Runtime command
-   Minimum vRAM
-   Container size

Cold start load time and runtime command are displayed in the **Performance insights** tab. Minimum vRAM and container size are displayed in the **Model details** section on the right side of the model details page.

## Cold start load time {#cold-start-load-time .section}

Cold start load time is the time, measured in seconds, that vLLM requires to load the model weights into GPU memory after the weights have been downloaded and copied into the container. It does not include image pull time or model weight download time.

Because the time to load model weights into GPU memory depends on GPU hardware, cold start load time differs by GPU type and GPU count.

## Runtime command {#runtime-command .section}

The runtime command is the vLLM command used to start the model server during benchmark validation for a given hardware configuration. Click **View** in the **Runtime command** column on the **Performance insights** tab to open a popover that displays the command in copyable format.

You can use the runtime command to reproduce the exact benchmark conditions, audit the configuration used during validation, or derive a starting point for your own deployment.

## Minimum vRAM {#minimum-vram .section}

Minimum vRAM is the minimum amount of GPU memory, in GiB, required to load and serve the model. Minimum vRAM does not vary by hardware configuration.

Use minimum vRAM to verify that your target GPU has enough memory before committing to a model. The **Minimum vRAM** sidebar slider in the catalog filters the model list to exclude models whose minimum vRAM requirement exceeds the value you set.

## Container size {#container-size .section}

Container size is the size of the model container image in GiB.

Use container size to plan available node storage and to estimate image pull time in your environment. The **Container size** sidebar slider in the catalog filters the model list to exclude models whose container image exceeds the size you set.

## Additional resources

-   [Discover and evaluate models in the model catalog](viewing-models-in-the-catalog.dita)
