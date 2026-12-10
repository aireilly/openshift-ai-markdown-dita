---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Batch inference for Distributed Inference with llm-d {#llmd-batch-inference-overview}

Use batch inference with Distributed Inference with llm-d to submit large volumes of inference requests as asynchronous jobs and retrieve results later, without maintaining active connections.

## Breaking changes in Red Hat OpenShift AI 3.6 {#llmd-batch-inference-breaking-change .section}

Red Hat OpenShift AI 3.6 removes synchronous batch dispatch; every `LLMBatchGateway` resource must use asynchronous dispatch.

!!! important
    The `dispatchMode` field still exists for compatibility, but `async` is its only accepted value: the 3.6 operator rejects `dispatchMode: sync`.

The following `LLMBatchGateway` fields change in 3.6:

| Field | Change in 3.6 |
|---|---|
| `processor.asyncConfig` | Always required. |
| `dispatchMode` | `async` is the only accepted value; `sync` is rejected. |
| `globalInferenceGateway` | Removed. Each `processor.modelGateways` entry now maps a model to its `InferencePool`, `InferenceObjective`, and queues. |
| `spec.redis`, and the `redis` and `valkey` values of `dbBackend` | Removed. Job records are stored in PostgreSQL only. |
| `heartbeatInterval` | Removed. |
| `progressTTLSeconds` | Deprecated and ignored. Use `progressUpdateInterval`. |
| `concurrency.global`, `concurrency.perEndpoint` | Still accepted, but no longer limit dispatch. Size worker pools instead. `concurrency.recovery` still limits startup recovery. |

| | Red Hat OpenShift AI 3.5 | Red Hat OpenShift AI 3.6 |
|---|---|---|
| Dispatch model | Synchronous dispatch, with asynchronous dispatch as an option | Asynchronous dispatch only; `processor.asyncConfig` is required |
| Inference gateway configuration | `globalInferenceGateway`, or per-model URLs | `processor.asyncConfig.inferenceGateway`, with one `processor.modelGateways` entry per model |
| Async dispatch queue | Redis or Valkey | PostgreSQL \(`sql`\) or Redis or Valkey \(`redis`\); examples use PostgreSQL |
| Job record storage | PostgreSQL, or Redis or Valkey | PostgreSQL only |

## When to use batch inference {#llmd-when-to-use-batch-inference .section}

The batch inference subsystem persists jobs across gateway pod restarts and uses priority-aware scheduling to run batch workloads during low-utilization periods, protecting real-time inference service level objectives \(SLOs\) on shared GPU infrastructure.

Use batch inference for workloads where immediate responses are not required and you need to maximize throughput across a large volume of requests while meeting defined completion time targets. Batch inference enables use cases including the following:

-   Autonomous background agents performing multi-step reasoning and deep research
-   Offline evaluations
-   Dataset processing
-   Embedding generation
-   Large-scale model evaluation

All of these use cases follow the same workflow: upload a JSONL input file, create a batch job, monitor progress, and download results. The specific use case is determined by the content and structure of the JSONL input file you provide.

Batch inference provides the following benefits:

-   Increases GPU infrastructure use by filling capacity during periods of lower interactive traffic
-   Protects real-time inference SLOs by running batch workloads at lower priority without interfering with interactive traffic
-   Enables cost-optimized processing by taking advantage of differential billing between batch and interactive workloads

## Inference modes in Distributed Inference with llm-d {#llmd-inference-modes .section}

Distributed Inference with llm-d supports two inference modes that address different latency and throughput requirements:

Real-time inference
:   Synchronous request-response with latency on the order of seconds to minutes. Model servers process requests immediately. Use real-time inference for interactive applications such as chatbots, code completion, and live search.

Batch inference
:   Asynchronous fire-and-forget job submission with latency on the order of hours. You can submit requests as batch jobs through the OpenAI-compatible `/v1/batches` API. Requests are processed in the background. Use batch inference for high-volume workloads that do not require immediate responses, such as embedding generation and model evaluation.

## Installation architecture {#llmd-batch-inference-installation-architecture .section}

The batch inference installation spans four layers: platform and operator enablement, BatchGateway workload configuration, inference routing and flow control, and backing services.

For the full breakdown of these layers, see the batch inference architecture overview.

## Batch inference architecture {#llmd-batch-inference-architecture .section}

The batch inference subsystem consists of the following components:

Batch gateway API server
:   Exposes the OpenAI-compatible `/v1/batches` and `/v1/files` endpoints. Receives batch job submissions, validates input files, and stores job metadata. The API server is deployed and managed by the BatchGateway operator.

Core processor
:   Deployed as a `StatefulSet`. Ingests each job's input file and manages job and file bookkeeping state. When it ingests an input file, the processor hashes each request's system prompt and sorts each model's requests by that hash, so requests with exactly the same system prompt are submitted to the queue grouped together, ordered to improve prefix-cache reuse. Requests without a system prompt are submitted last. This grouping happens at submission time, before dispatch: in asynchronous dispatch, the queue is deadline-ordered and pulled by several workers and partitions, so grouped requests are not guaranteed to reach model servers together.

Async processor
:   Deployed separately from the core processor. Consumes requests from the configured `processor.asyncConfig` queue and dispatches them to model servers through the internal ClusterIP gateway, and writes results to S3-compatible or filesystem storage. Rate-limited and server-error responses are retried with exponential backoff. The async processor works with Distributed Inference with llm-d request routing and flow control, so batch workloads benefit from prefix-cache-aware routing and automatic load balancing.

Garbage collector
:   Periodically cleans up completed, failed, and expired batch jobs based on configurable retention periods. Removes associated input and output files from storage.

Job records, including job state, request counts, and token usage, are stored in PostgreSQL. The async dispatch queue is stored either in PostgreSQL, with the `sql` transport, or in Redis or Valkey, with the `redis` transport; see the transport variants concept to choose one. The subsystem also requires S3-compatible storage or filesystem storage for batch input and output files.

!!! important
    The Batch API is asynchronous from the caller's perspective even though the BatchGateway operator also runs a core processor and a separate async processor internally. Do not confuse the user-facing Batch API with the internal async processor component.

## OpenAI Batch API compatibility {#llmd-openai-batch-api-compatibility .section}

The batch inference API is compatible with the OpenAI Batch API specification. You submit batch jobs by uploading a JSONL input file through the `/v1/files` endpoint and creating a batch job through the `/v1/batches` endpoint. The batch inference subsystem supports the `/v1/chat/completions`, `/v1/completions`, `/v1/embeddings`, `/v1/responses`, and `/v1/moderations` inference endpoints within batch requests.

Each line in the JSONL input file has one inference request with a unique `custom_id` that correlates the request to its result in the output file. The API server validates the input file format before scheduling the job.

By default, an input file is limited to 50,000 lines and 200 MiB. These limits are configurable. Input files and output files are retained for 90 days by default. Optionally, you can apply a `RateLimitPolicy` on the external gateway to enforce per-user rate limiting for batch API requests.

## Priority-aware dispatching for batch workloads {#llmd-priority-aware-dispatching .section}

The batch gateway maintains an internal priority queue of jobs sorted by SLO deadline. Each job SLO is computed from its `completion_window` at creation time, so jobs with the nearest deadline are processed first.

You can use shared GPU infrastructure for both real-time and batch workloads without dedicated GPU pools for each workload type. To achieve this, enable flow control in the llm-d router and configure the batch gateway to use it. In this setup, the SLOs of real-time workloads are protected while batch workloads make progress toward completion by using free GPU capacity. When dispatching inference requests, the async processor sends the `x-llm-d-inference-objective` header set to the `inferenceObjective` value configured on its `processor.modelGateways` entry for that model, for example `batch-sheddable`. Batch traffic uses a negative-priority `InferenceObjective`, so that it is dispatched only when capacity is available and is the first traffic shed under saturation. Router flow control is off by default; creating the `InferenceObjective` resources alone does not protect interactive traffic. For the router configuration and the `InferenceObjective` resource definitions, see the flow control overview.

## Multi-tenancy {#llmd-multi-tenancy .section}

The batch inference subsystem supports multi-tenancy through the `X-MaaS-Username` header. Each user's batch jobs and files are isolated. Authentication is delegated to the external gateway's `AuthPolicy`, which validates bearer tokens in the `Authorization` header \(Kubernetes ServiceAccount tokens or user tokens\) and injects the authenticated username into the request headers for the batch gateway to use for tenant identification.

You can additionally integrate batch inference with Models as a Service \(MaaS\) so that batch and interactive workloads share unified API key authentication, by enabling the AI Gateway's MaaS sub-component alongside BatchGateway, applying the matching namespace route-attachment labels, and configuring `apiServer.config.batchAPI.passThroughHeaders` so the Batch API forwards the caller's identity to internal model routes. The SQL transport is the preferred choice for MaaS integration, because it avoids adding Redis as a second stateful dependency. MaaS integration through the platform-managed `DataScienceCluster` path is not yet a documented configuration.
