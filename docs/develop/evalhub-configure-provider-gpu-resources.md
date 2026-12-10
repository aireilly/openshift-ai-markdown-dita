---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure GPU resources for an evaluation provider {#evalhub-configure-provider-gpu-resources}

Configure GPU resources for custom evaluation providers in EvalHub to run GPU-accelerated benchmarks and evaluate local model weights directly inside the evaluation job container.

## Prerequisites

-   You understand Kubernetes extended resources for GPUs.
-   You have an existing custom provider or plan to create one. See [evalhub-add-a-custom-provider-configmap.md](evalhub-add-a-custom-provider-configmap.md).
-   Optional: If you use Kueue for quota management, you have configured a cluster queue and recource flavors for GPU resources. See [evalhub-configure-kueue-for-evaluation-jobs.md](evalhub-configure-kueue-for-evaluation-jobs.md).

## About this task

Evaluation providers declare GPU requirements in the YAML configuration under the `runtime.k8s.gpu` block. EvalHub propagates these requirements to evaluation job pods so that Kubernetes schedules them on nodes with available GPUs. CPU-only providers omit the `gpu` block entirely.

The configuration behavior differs based on whether evaluation jobs are submitted with a Kueue queue:

-   **Without a queue:** EvalHub applies both GPU resource requests and the `node_selector` from the provider configuration. The Kubernetes scheduler places the pod on a node matching the specified labels.
-   **With a queue:** EvalHub applies GPU resource requests for Kueue quota accounting but omits `node_selector`.

## Procedure

1.  Add the `gpu` block to your provider `runtime.k8s` configuration in `evalhub-provider-my-custom-provider.yaml`:

    -   For providers that you use with direct scheduling with node selection \(without Kueue\):

        ```yaml
        runtime:
          k8s:
            image: quay.io/my-org/my-adapter:latest
            cpu_request: "2"
            memory_request: "4Gi"
            cpu_limit: "8"
            memory_limit: "16Gi"
            gpu:
              resource: nvidia.com/gpu
              count: 1
              node_selector:
                nvidia.com/gpu.product: NVIDIA-L4
        ```

        where:

        `gpu.resource`
        :   Kubernetes extended resource name for the GPU type. Common values: `nvidia.com/gpu`, `amd.com/gpu`.

        `gpu.count`
        :   Number of GPU units to request.

        `node_selector`
        :   Node label key-value pairs for targeting a specific GPU model or node pool.

    -   For providers that you use with Kueue-managed scheduling:

        ```yaml
        runtime:
          k8s:
            image: quay.io/my-org/my-adapter:latest
            cpu_request: "2"
            memory_request: "4Gi"
            gpu:
              resource: nvidia.com/gpu
              count: 1
              # node_selector
        ```

        Omit `node_selector` when using Kueue. Kueue selects an appropriate `ResourceFlavor` configuration based on the `ClusterQueue` and applies the resource flavor `nodeLabels` at admission time.

    -   For multi-GPU providers, set `count` to the number of GPUs you require

        ```yaml
        runtime:
          k8s:
            image: quay.io/my-org/multi-gpu-adapter:latest
            gpu:
              resource: nvidia.com/gpu
              count: 2
        ```

        Kubernetes sets the resource request and limit to the `count` value.


    {.choices}
2.  Apply the provider configuration:

    -   If you use a `ConfigMap`, apply the updated custom resource:

        ```terminal
        $ oc apply -f evalhub-provider-my-custom-provider.yaml
        ```

        The TrustyAI Operator detects the change and restarts the EvalHub deployment to load the updated provider configuration.

    -   If you use REST API, send a `PATCH` or `PUT` request to update the provider:

        ```terminal
        $ curl -X PATCH \
          -H "Authorization: Bearer $EVALHUB_TOKEN" \
          -H "X-Tenant: $EVALHUB_TENANT" \
          -H "Content-Type: application/json" \
          "$EVALHUB_BASE_URL/api/v1/evaluations/providers/<provider_id>" \
          -d '[{"op": "replace", "path": "/runtime/k8s/gpu", "value": {
            "resource": "nvidia.com/gpu",
            "count": 1
          }}]'
        ```


    {.choices}

## Verification

Verify that the GPU configuration is applied correctly:

1.  Submit a test evaluation job using the provider. See [evalhub-submit-an-evaluation-job.md](evalhub-submit-an-evaluation-job.md).
2.  Confirm that the evaluation job runs successfully and the pod is scheduled on a GPU node:

    ```terminal
    $ oc get pod -l evalhub.trustyai.opendatahub.io/job-id=<job_id> -n <namespace> -o wide
    ```

    The pod must show `Running` status and be scheduled on a node with GPU resources.


## Next steps

**Troubleshooting GPU scheduling issues:**

-   If the job status shows `MESSAGE_CODE_GPU_UNAVAILABLE`, the Kueue queue lacks sufficient GPU capacity. Check the `ClusterQueue` configuration and ensure `ResourceFlavors` are properly configured.
-   If the pod remains in `Pending` state, check pod events for scheduling failures:

    ```terminal
    $ oc describe pod -l evalhub.trustyai.opendatahub.io/job-id=<job_id> -n <namespace>
    ```

    Common issues include insufficient GPU nodes matching the `node_selector` or all available GPUs already allocated to other pods.
