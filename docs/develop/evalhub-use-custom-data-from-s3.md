---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use custom data from S3 for EvalHub evaluations {#evalhub-use-custom-data-from-s3}

You can load external test datasets from S3-compatible storage, such as MinIO or Amazon S3, before an evaluation runs. When configured, EvalHub schedules an init container that downloads the data to `/test_data` inside the Job pod. The adapter can then read the files from that path.

## Prerequisites

-   You have an S3-compatible storage endpoint with your test data set already uploaded to a bucket.
-   You have the S3 credentials for your storage endpoint.

## About this task

!!! note
    This feature only applies when EvalHub runs benchmarks as Jobs. It does not apply to local-only evaluation runs.

## Procedure

1.  Create a Secret containing your S3 credentials in the `my-s3-credentials.yaml` file:

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: my-s3-credentials
      namespace: <namespace>
    type: Opaque
    stringData:
      AWS_ACCESS_KEY_ID: "<your_access_key>"
      AWS_SECRET_ACCESS_KEY: "<your_secret_key>"
      AWS_DEFAULT_REGION: "<your_region>"
      AWS_S3_ENDPOINT: "<your_s3_endpoint>"
    ```

    where:

    -   `AWS_DEFAULT_REGION` defines the region for your S3-compatible storage, for example `us-east-1`.
    -   `AWS_S3_ENDPOINT` defines the endpoint URL for your S3-compatible storage, for example [`https://minio.example.com:9000`](https://minio.example.com:9000) for MinIO. For Amazon S3, you can omit this field or use the default AWS endpoint.
2.  Apply the Secret:

    ```terminal
    $ oc apply -f my-s3-credentials.yaml
    ```

3.  When you submit an evaluation job, add a `test_data_ref` block to each benchmark that requires external data:

    Example S3 test data configuration in a job submission:

    ```json
    "benchmarks": [
      {
        "provider_id": "lm_evaluation_harness",
        "benchmark_id": "mmlu",
        "test_data_ref": {
          "s3": {
            "bucket": "my-eval-data",
            "key": "datasets/mmlu",
            "secret_ref": "my-s3-credentials"
          }
        }
      }
    ]
    ```

    where:

    -   `s3.bucket` defines the S3 bucket name.
    -   `s3.key` defines the S3 key prefix for the data set files.
    -   `s3.secret_ref` defines the name of the `Secret` containing the S3 credentials.

        For the full job submission request, see [evalhub-submit-an-evaluation-job.md\#](evalhub-submit-an-evaluation-job.md).

        The init container downloads all objects under the specified S3 prefix to `/test_data`, preserving the relative directory structure. The `secret_ref` must reference a `Secret` in the tenant namespace.

        !!! note
            The expected file format and directory structure of the test data depend on the adapter and benchmark. See the adapter documentation for the required data layout.

        Alternatively, use the CLI:

        ```terminal
        $ evalhub eval run \
            --name s3-data-eval \
            --model-url http://my-model.my-namespace.svc.cluster.local:8080/v1 \
            --model-name my-model \
            --provider lm_evaluation_harness \
            --benchmark mmlu \
            --test-data-s3-bucket my-eval-data \
            --test-data-s3-key datasets/mmlu \
            --test-data-s3-secret my-s3-credentials
        ```

        Alternatively, use the Python SDK:

        ```python
        from evalhub.models import (
            JobSubmissionRequest, ModelConfig, BenchmarkConfig,
            TestDataRef, S3TestDataRef
        )
        
        job = client.jobs.submit(JobSubmissionRequest(
            name="s3-data-eval",
            model=ModelConfig(
                url="http://my-model.my-namespace.svc.cluster.local:8080/v1",
                name="my-model"
            ),
            benchmarks=[
                BenchmarkConfig(
                    id="mmlu",
                    provider_id="lm_evaluation_harness",
                    test_data_ref=TestDataRef(
                        s3=S3TestDataRef(
                            bucket="my-eval-data",
                            key="datasets/mmlu",
                            secret_ref="my-s3-credentials",
                        )
                    ),
                )
            ],
        ))
        ```

        Collections also support `test_data_ref` on individual benchmarks, allowing you to define custom data sources as part of a reusable evaluation suite.


## Verification

-   Confirm that the job completes successfully. If the init container fails to download data from S3, the job transitions to the `failed` state.

    ```terminal
    $ curl -s \
        -H "Authorization: Bearer $TOKEN" \
        -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .status.state
    ```

    If the job fails, check the init container logs for download errors:

    ```terminal
    $ oc logs <pod_name> -c init -n <namespace>
    ```
