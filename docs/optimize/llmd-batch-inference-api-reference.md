---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Batch inference API reference {#llmd-batch-inference-api-reference}

The batch inference subsystem for Distributed Inference with llm-d exposes OpenAI-compatible REST API endpoints for submitting and managing asynchronous batch inference jobs, and an `LLMBatchGateway` custom resource for configuring the workload that implements them.

## When to use this reference {#when-to-use-this-reference .section}

Consult this reference when you need to do the following:

-   Use optional parameters not covered in the basic workflow, such as metadata or filtering options
-   Look up batch lifecycle states
-   Troubleshoot API errors by reviewing status codes and error response formats
-   Find where to look up the `LLMBatchGateway` custom resource's fields for your installed release
-   Integrate batch inference into automated workflows or scripts

All requests require a bearer token in the `Authorization` header. Use a Kubernetes ServiceAccount token or a user token validated by the gateway `AuthPolicy`.

## /v1/batches endpoints {#v1batches-endpoints .section}

The `/v1/batches` endpoints manage batch inference jobs.

| POST /v1/batches — Create a batch job | |
|---|---|
| **Request body** | |
| `input_file_id` \(required\) | The ID of the uploaded JSONL input file. The file `purpose` field must be set to `batch`. |
| `endpoint` \(required\) | The inference endpoint to use for all requests in the batch. Supported values: `/v1/chat/completions`, `/v1/completions`, `/v1/embeddings`, `/v1/responses`, `/v1/moderations`. |
| `completion_window` \(required\) | The time window for batch completion. Accepts any valid Go duration string, such as `"1h"`, `"30m"`, `"24h"`, or `"48h"`. |
| `metadata` \(optional\) | A map of key-value pairs for custom metadata. Maximum 16 pairs; keys up to 64 characters, values up to 512 characters. |
| **Response** | A Batch object with `status: validating`. |

| GET /v1/batches/ — Retrieve batch status | |
|---|---|
| **Path parameter** | |
| `batch_id` \(required\) | The ID of the batch to retrieve. |
| **Response** | A Batch object with current status, request counts, and file IDs. |

| GET /v1/batches — List batches | |
|---|---|
| **Query parameters** | |
| `limit` \(optional\) | Maximum number of batches to return. Default: 20, maximum: 100. |
| `after` \(optional\) | An integer offset for pagination. Returns batches starting from this position in the result set. |
| **Response** | A list of Batch objects for the authenticated user. |

| POST /v1/batches//cancel — Cancel a batch | |
|---|---|
| **Path parameter** | |
| `batch_id` \(required\) | The ID of the batch to cancel. The batch must be in `validating`, `in_progress`, or `cancelling` status. |
| **Response** | A Batch object with `status: cancelling` \(if the job was in progress\) or `status: cancelled` \(if the job was still queued\). |

## /v1/files endpoints for batch inference {#v1files-endpoints-for-batch-inference .section}

The `/v1/files` endpoints in the batch inference context manage JSONL input and output files.

| POST /v1/files — Upload a file | |
|---|---|
| **Form data** | |
| `file` \(required\) | The JSONL file to upload. Maximum size: 200 MiB. |
| `purpose` \(required\) | Must be `batch`. |
| **Response** | A File object with `id`, `filename`, `bytes`, `purpose`, and `created_at`. |

| GET /v1/files — List files | |
|---|---|
| **Query parameters** | |
| `limit` \(optional\) | Maximum number of files to return. Default: 20, maximum: 10,000. |
| `after` \(optional\) | An integer offset for pagination. Returns files starting from this position in the result set. |
| **Response** | A list wrapper with `data` \(array of File objects\), `has_more` \(boolean\), `first_id`, and `last_id`. |

| GET /v1/files/ — Retrieve file metadata | |
|---|---|
| **Path parameter** | |
| `file_id` \(required\) | The ID of the file to retrieve metadata for. |
| **Response** | A File object with metadata including `id`, `filename`, `bytes`, `purpose`, and `created_at`. |

| GET /v1/files//content — Download file content | |
|---|---|
| **Path parameter** | |
| `file_id` \(required\) | The ID of the file whose content to download. Use this to retrieve batch output files. |
| **Response** | The raw JSONL file content. |

| DELETE /v1/files/ — Delete a file | |
|---|---|
| **Path parameter** | |
| `file_id` \(required\) | The ID of the file to delete. |
| **Response** | A deletion confirmation with the file ID and `deleted: true`. |

## JSONL input and output format {#jsonl-input-and-output-format .section}

Each line in the input JSONL file must be a valid JSON object:

| Field | Type | Required | Description |
|---|---|---|---|
| `custom_id` | string | Yes | A unique identifier for this request. Used to correlate the request with its result in the output file. |
| `method` | string | Yes | The HTTP method. Must be `POST`. |
| `url` | string | Yes | The inference endpoint path. Supported values: `/v1/chat/completions`, `/v1/completions`, `/v1/embeddings`, `/v1/responses`, `/v1/moderations`. |
| `body` | object | Yes | The request body, following the same schema as the corresponding synchronous inference endpoint. Must include the `model` field. |

Example input line:

```json
{"custom_id": "req-001", "method": "POST", "url": "/v1/chat/completions", "body": {"model": "<model_name>", "messages": [{"role": "user", "content": "What is Kubernetes?"}], "max_tokens": 100}}
```

Each line in the output JSONL file contains the result for one input request:

| Field | Type | Description |
|---|---|---|
| `id` | string | A unique identifier for this response. |
| `custom_id` | string | The `custom_id` from the corresponding input request, used for correlation. |
| `response` | object | Contains `status_code` \(integer\) and `body` \(object\). The `body` follows the same schema as the corresponding synchronous inference endpoint response. |
| `error` | object or null | If the request failed, contains `code` \(string\) and `message` \(string\). Null for successful requests. |

## Batch lifecycle states {#batch-lifecycle-states .section}

A batch job transitions through the following states:

| State | Description |
|---|---|
| `validating` | The input file is being validated. The batch transitions to `in_progress` if validation succeeds, or to `failed` if the input file is malformed. |
| `in_progress` | Individual inference requests are being processed by the async processor. The batch remains in this state until all requests are completed or the batch is cancelled. |
| `finalizing` | All requests have been processed. The output file is being assembled and uploaded to storage. |
| `completed` | The batch finished successfully. The `output_file_id` is set and results are available for download. |
| `failed` | The batch failed due to validation errors or unrecoverable processing errors. Check the `error_file_id` for details. |
| `expired` | The batch did not complete within the `completion_window`. |
| `cancelling` | A cancellation request has been received. The processor stops dispatching new requests. |
| `cancelled` | The batch was cancelled. Requests completed before cancellation are included in the output file. |

## Rate limits and scale limits {#rate-limits-and-scale-limits .section}

| Limit | Default value | Description |
|---|---|---|
| Maximum lines per input file | 50,000 | The default maximum number of lines in a single JSONL input file. This limit is configurable. |
| Maximum input file size | 200 MiB | The default maximum size of an uploaded JSONL input file. This limit is configurable. |

Retention defaults:

| Data | Default retention | Description |
|---|---|---|
| Input and output files | 90 days | Files are deleted after the retention period. Setting output retention to `0` keeps results until you delete them. |
| Batch events | 30 days | Batch event records are deleted after the retention period. |

Optionally, you can apply a `RateLimitPolicy` on the external gateway to enforce per-user rate limiting for batch API requests. The rate limit value is defined in the policy configuration.

## LLMBatchGateway custom resource {#llmbatchgateway-custom-resource .section}

```text
apiVersion: batch.llm-d.ai/v1alpha1
kind: LLMBatchGateway
```

The BatchGateway operator watches this resource and deploys the API server, core processor `StatefulSet`, async processor `Deployment`, and garbage collector. It configures the workload's database backend, file storage, async transport \(PostgreSQL or Redis/Valkey\), model routing, and TLS.

Field availability is release-dependent, so this reference does not enumerate every field. Confirm the installed CRD before copying an example:

```text
kubectl explain llmbatchgateway.spec --recursive
```

The configuration procedures in this release's installation topics show worked `LLMBatchGateway` examples for the required fields, including `processor.asyncConfig`, `processor.modelGateways`, and `fileStorage`.
