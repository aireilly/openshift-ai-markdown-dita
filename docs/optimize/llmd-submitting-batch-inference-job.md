---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Submit a batch inference job {#llmd-submitting-batch-inference-job}

You can submit a batch inference job to process large volumes of inference requests asynchronously through the OpenAI-compatible `/v1/batches` and `/v1/files` API endpoints. Batch jobs persist across gateway pod restarts and do not require an active client connection after submission.

## Prerequisites

-   The batch inference subsystem is configured by a cluster administrator and verified, with the external `/v1/batches` and `/v1/files` endpoints accessible.
-   You have an authentication token for the batch-gateway endpoint: a Kubernetes ServiceAccount token, a user token, or a Models as a Service \(MaaS\) API key if your deployment integrates with MaaS.
-   A deployed Distributed Inference with llm-d model is available for inference, with an `InferencePool` resource.
-   You have the batch-gateway API endpoint URL.

## About this task

Batch jobs are processed asynchronously only. A job moves through `validating`, `in_progress`, `finalizing`, and `completed`, or `failed`, states as the async processor dispatches its requests.

## Procedure

1.  Prepare a JSONL input file with one inference request per line. Each line must be a valid JSON object:

    ```text
    {"custom_id": "request-1", "method": "POST", "url": "/v1/chat/completions", "body": {"model": "<model_name>", "messages": [{"role": "user", "content": "Summarize the benefits of container orchestration."}], "max_tokens": 256}}
    {"custom_id": "request-2", "method": "POST", "url": "/v1/chat/completions", "body": {"model": "<model_name>", "messages": [{"role": "user", "content": "Explain Kubernetes networking."}], "max_tokens": 256}}
    ```

    `custom_id` specifies a unique identifier for correlating this request with its result in the output file. `method` must be `POST`. `url` specifies the inference endpoint path: `/v1/chat/completions`, `/v1/completions`, `/v1/embeddings`, `/v1/responses`, or `/v1/moderations`. `body` specifies the request body, following the same schema as the corresponding synchronous inference endpoint.

    This example shows chat completion requests. You can use this same workflow for different use cases such as embedding generation, offline evaluations, or dataset processing by adjusting the content and structure of your JSONL file. Save this file locally, for example as `batch-input.jsonl`.

2.  Upload the input file to the batch gateway.

    ```bash
    curl -s -X POST "https://<batch_gateway_url>/v1/files" \
      -H "Authorization: Bearer <auth_token>" \
      -F "file=@batch-input.jsonl" \
      -F "purpose=batch"
    ```

    The response includes a `file_id` that you use to create the batch job. For additional file operations such as listing files, retrieving file metadata, or deleting files, see the batch inference API reference.

3.  Create a batch job using the uploaded file.

    ```bash
    curl -s -X POST "https://<batch_gateway_url>/v1/batches" \
      -H "Authorization: Bearer <auth_token>" \
      -H "Content-Type: application/json" \
      -d '{
        "input_file_id": "<file_id>",
        "endpoint": "/v1/chat/completions",
        "completion_window": "24h"
      }'
    ```

    The response includes a `batch_id` and shows the initial status as `validating`. This example shows required parameters only; for optional parameters such as custom metadata or batch listing and filtering options, see the batch inference API reference.

4.  Poll the batch job status until it reaches `completed`.

    ```bash
    curl -s "https://<batch_gateway_url>/v1/batches/<batch_id>" \
      -H "Authorization: Bearer <auth_token>"
    ```

    The batch job transitions through `validating`, `in_progress`, `finalizing`, and `completed` states. A completed batch response includes `output_file_id` and `request_counts`. Poll every 10-30 seconds for a test batch; use a longer interval for production batches.

5.  Retrieve the batch results by downloading the output file.

    ```bash
    curl -s "https://<batch_gateway_url>/v1/files/<output_file_id>/content" \
      -H "Authorization: Bearer <auth_token>"
    ```

    The output is a JSONL file with one result per line, correlated by `custom_id`. Input and output files are deleted after 90 days by default, so download results promptly, or ask your administrator to extend retention.

    If `request_counts.failed` is greater than 0, the batch can still report `completed`. Download the file named by `error_file_id` to see the failed requests:

    ```bash
    curl -s "https://<batch_gateway_url>/v1/files/<error_file_id>/content" \
      -H "Authorization: Bearer <auth_token>"
    ```

6.  Optional: cancel a batch job.

    ```bash
    curl -s -X POST "https://<batch_gateway_url>/v1/batches/<batch_id>/cancel" \
      -H "Authorization: Bearer <auth_token>"
    ```

    You can cancel a batch job in the `validating`, `in_progress`, or `cancelling` state. A job still queued in the `validating` state is cancelled immediately and transitions directly to `cancelled`. A job already being processed in the `in_progress` state transitions through `cancelling` to `cancelled` as the processor winds down. Requests already completed before cancellation are included in the output file.


## Verification

-   Verify that the batch job completed successfully by checking the `status` field in the batch response. A successful batch shows `status: completed` with `request_counts.failed: 0`. A `completed` batch with `request_counts.failed` above 0 contains failed requests; see the file named by `error_file_id`.
-   Verify that the output file contains results for all input requests by comparing the number of lines in the output file with the `request_counts.total` value.

## Next steps

For the complete `LLMBatchGateway` and Batch API field reference, see the batch inference API reference.
