---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Batch inference installation architecture {#batch-inference-architecture-overview}

Red Hat OpenShift AI self-managed batch inference has four installation layers. Understanding the layers helps you plan which resources you must create.

## The four layers {#the-four-layers .section}

Batch inference installs across four layers:

1.  **Platform and operator enablement**: your `DataScienceCluster` enables the AI Gateway and BatchGateway operators. The RHOAI operator and AI Gateway operator perform the reconciliation.
2.  **BatchGateway workload configuration**: an `LLMBatchGateway` custom resource, watched and reconciled by the BatchGateway operator. Enabling the component does not create this resource.
3.  **Inference routing and flow control**: an internal `Gateway`, per-model `HTTPRoute` resources, and `InferenceObjective` resources that isolate batch traffic from interactive traffic.
4.  **Backing services**: PostgreSQL for metadata and job state, S3-compatible object storage or an RWX `PersistentVolumeClaim` for batch files, and Redis or Valkey only when you select the `asyncConfig.redis` transport.

The product documentation covers all four layers. Enabling `aigateway.batchGateway.managementState: Managed` in the `DataScienceCluster` covers only layer 1 and selected platform dependencies. You supply the remaining layers.

## Operator enablement through the DataScienceCluster {#operator-enablement-through-the-datasciencecluster .section}

Your platform team manages the RHOAI operator subscription and the `DataScienceCluster` directly. Setting `spec.components.aigateway.managementState: Managed` and `spec.components.aigateway.batchGateway.managementState: Managed` in the `DataScienceCluster` triggers the following reconciliation chain:

1.  The RHOAI operator watches the `DataScienceCluster`.
2.  The AI Gateway component reconciles when its `managementState` is `Managed`.
3.  The AI Gateway operator deploys the BatchGateway operator.
4.  The BatchGateway operator watches `LLMBatchGateway` resources and deploys its workloads when one is created.

## Batch API versus async processor {#batch-api-versus-async-processor .section}

These terms describe different layers of the same feature, and documentation and support conversations use them precisely:

Asynchronous batch inference
:   The user-facing, OpenAI-compatible workflow: upload a JSONL file to `/v1/files`, create a job at `/v1/batches`, poll the job, and download the output file.

BatchGateway
:   The API server, core processor, additional async processor, and garbage collector that implement the asynchronous batch inference workflow.

Async dispatch
:   The queue-based dispatch model required by Red Hat OpenShift AI 3.6. It uses a Redis/Valkey or SQL queue plus dispatch gates and worker pools. Enabling `batchGateway.managementState: Managed` does not by itself enable async dispatch; you must also configure `processor.asyncConfig` on the `LLMBatchGateway` resource.

!!! important
    The Batch API is asynchronous from the caller's perspective even though the BatchGateway operator also runs a core processor and a separate async processor internally. Do not confuse the user-facing Batch API with the internal async processor component.

## Ownership matrix {#ownership-matrix .section}

Use this matrix to confirm what the `DataScienceCluster` manages and what you must create separately.

| Resource or setting | Managed by the DataScienceCluster | Required action |
|---|---|---|
| AI Gateway operator | Created by the RHOAI operator through the DSC and OLM | Set the `aigateway` component to `Managed` |
| BatchGateway operator | Deployed by the AI Gateway operator when enabled | Set `aigateway.batchGateway` to `Managed`; do not install a second copy |
| `LLMBatchGateway` custom resource | Not created | Create separately |
| PostgreSQL | Not managed | Provide production PostgreSQL |
| Redis or Valkey | Not managed | Required only for the `asyncConfig.redis` transport; the SQL transport reuses PostgreSQL |
| S3-compatible storage or RWX `PersistentVolumeClaim` | Not managed | Provide file storage |
| Internal ClusterIP gateway | Not created | Create separately |
| Internal model `HTTPRoute` | Not created | Create separately for each model |
| External Batch API `HTTPRoute` | Not created | Use `spec.httpRoute` when the installed operator supports it, or create separately |
| `InferenceObjective` resources | Not created | Create an interactive and a batch priority objective |
| Kuadrant `AuthPolicy` and `RateLimitPolicy` | Not created | Optional, required only if Kuadrant is your policy layer |
| Batch API TLS and backend trust configuration | Not created | Configure according to your gateway and certificate model |

Related information:

-   `llmd-batch-inference-overview.dita`
-   `batch-inference-transport-variants.dita`
