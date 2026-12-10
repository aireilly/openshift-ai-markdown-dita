---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Deployment strategies for resource optimization {#deployment-strategies-for-resource-optimization}

To optimize resource usage and manage downtime during model rollouts, you can configure the deployment strategy for your inference services. Choosing the appropriate strategy depends on your cluster’s available quotas, especially hardware accelerators such as GPUs, and your tolerance for service interruptions.

There are two primary deployment strategies available for model serving:

Rolling update
:   This strategy ensures zero downtime and continuous availability of the model. New inference service pods start while the existing pods are running. Traffic is switched to the new pods only after they are fully ready, and then the old pods are terminated.

    However, rolling updates require increased resources such as CPU, memory, and GPUs during the update process. Plan for approximately 200% of the pod requests as headroom during the update because parallel instances exist briefly.

Recreate
:   This strategy prioritizes resource conservation over availability. All existing inference service pods are terminated before the new pods attempt to launch.

    However, this method requires a period of downtime. The model endpoint is unavailable and returns errors between the termination of the old pod and the readiness of the new pod.

## Choosing a deployment strategy {#_choosing_a_deployment_strategy .section}

Choose the deployment strategy that best fits your availability requirements and resource quotas. The following table compares the rolling update and recreate strategies.

<table>
<thead>
<tr><th>Strategy</th><th>Description</th><th>Resource impact</th><th>Recommended scenarios</th></tr>
</thead>
<tbody>
<tr><td><p><b>Rolling update</b></p></td><td><p>Replaces pods gradually to ensure zero downtime. Traffic switches to new pods only after they are fully ready.</p></td><td><p><b>High:</b> Requires approximately 200% of the request resources to host parallel instances during the update.</p></td><td><ul><li><p><b>Production workloads:</b> Environments where the model must remain accessible without interruption.</p></li><li><p><b>High-quota clusters:</b> Namespaces with sufficient headroom to accommodate parallel instances.</p></li></ul></td></tr>
<tr><td><p><b>Recreate</b></p></td><td><p>Terminates the old pod before starting the new one. Service is unavailable during the update.</p></td><td><p><b>Low:</b> Consumption does not exceed 100%. Prevents <i>Insufficient Resources</i> errors.</p></td><td><ul><li><p><b>Resource-constrained environments:</b> Projects using scarce hardware, such as high-end GPUs, where double allocation is not possible.</p></li><li><p><b>Development and staging:</b> Environments where downtime does not impact business operations.</p></li><li><p><b>Batch processing:</b> Workflows where immediate availability is not critical.</p></li><li><p><b>Maintenance windows:</b> Periods where service unavailability is expected.</p></li></ul></td></tr>
</tbody>
</table>

!!! important
    The **Recreate** strategy severs the connection to the old pod immediately. Ensure that your traffic routing gateway and client applications can handle a temporary gap in service before applying this strategy.

!!! note
    The **Recreate** deployment strategy is available for all runtimes except **Distributed inference with llm-d**. If you select the **Distributed inference with llm-d** runtime, the deployment strategy options are not displayed and the system defaults to the Recreate strategy.
