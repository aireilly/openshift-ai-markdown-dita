---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Provide evaluation test data from a PVC {#evalhub-provide-evaluation-test-data-from-pvc}

If your test datasets are already stored on a `PersistentVolumeClaim` \(PVC\) resource in your cluster, you can use them directly for EvalHub evaluation jobs without configuring S3 credentials or waiting for data to download.

## Prerequisites

-   You have created a `PersistentVolumeClaim` in the same namespace as the evaluation job and populated it with your test data. EvalHub does not create or manage the PVC.
-   The PVC uses `ReadWriteMany` or `ReadOnlyMany` access mode. If the PVC uses `ReadWriteOnce`, the evaluation job pod might fail to schedule when another pod on a different node already mounts it.
-   You have organized the test data on the PVC in the directory structure that the adapter and benchmark expect.

## About this task

EvalHub mounts the PVC read-only at `/test_data` inside the evaluation job pod, and the adapter reads the data from that path.

!!! note
    You can use custom data from a PVC for EvalHub evaluations only when EvalHub runs benchmarks as jobs. You cannot use a PVC as a storage source for local-only evaluation runs.

## Procedure

1.  Add a `test_data_ref` block to each benchmark that requires data from a PVC when you submit an evaluation job:

    ```json
    "benchmarks": [
      {
        "provider_id": "lm_evaluation_harness",
        "benchmark_id": "mmlu",
        "test_data_ref": {
          "pvc": {
            "claim_name": "my-eval-data-pvc",
            "sub_path": "datasets/mmlu"
          }
        }
      }
    ]
    ```

    where:

    -   `pvc.claim_name` defines the name of the `PersistentVolumeClaim` resource in the evaluation job namespace. The PVC must already exist and contain the test data.
    -   `pvc.sub_path` defines an optional path within the PVC to mount at `/test_data` instead of the PVC root. Use this when a single PVC contains data for multiple benchmarks in separate directories.

        For the full job submission request, see [Submit an evaluation job](evalhub-submit-an-evaluation-job.md).

        EvalHub mounts the PVC read-only at `/test_data` in the adapter container. No init container is created for PVC-backed jobs.

        !!! note
            You cannot specify both `s3` and `pvc` in the same `test_data_ref` block. Each benchmark must use one storage source.

        !!! note
            The expected file format and directory structure of the test data depend on the adapter and benchmark. See the adapter documentation for the required data layout.

        Alternatively, use the CLI to provide evaluation test data:

        ```terminal
        $ evalhub eval run \
            --name pvc-data-eval \
            --model-url http://my-model.my-namespace.svc.cluster.local:8080/v1 \
            --model-name my-model \
            --provider lm_evaluation_harness \
            --benchmark mmlu \
            --test-data-pvc-claim-name my-eval-data-pvc \
            --test-data-pvc-sub-path datasets/mmlu
        ```

        Alternatively, use the Python SDK to provide evaluation test data:

        ```python
        from evalhub.models import (
            JobSubmissionRequest, ModelConfig, BenchmarkConfig,
            TestDataRef, PVCTestDataRef
        )
        
        job = client.jobs.submit(JobSubmissionRequest(
            name="pvc-data-eval",
            model=ModelConfig(
                url="http://my-model.my-namespace.svc.cluster.local:8080/v1",
                name="my-model"
            ),
            benchmarks=[
                BenchmarkConfig(
                    id="mmlu",
                    provider_id="lm_evaluation_harness",
                    test_data_ref=TestDataRef(
                        pvc=PVCTestDataRef(
                            claim_name="my-eval-data-pvc",
                            sub_path="datasets/mmlu",
                        )
                    ),
                )
            ],
        ))
        ```

        Collections also support `test_data_ref` on individual benchmarks, allowing you to define custom data sources as part of a reusable evaluation suite.


## Verification

-   Confirm that the job completes successfully. If the PVC does not exist or cannot be mounted, the job transitions to the `failed` state.

    ```terminal
    $ curl -s \
        -H "Authorization: Bearer $TOKEN" \
        -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .status.state
    ```

    If the job fails, check the pod events for scheduling or mount errors:

    ```terminal
    $ oc describe pod <pod_name> -n <namespace>
    ```
