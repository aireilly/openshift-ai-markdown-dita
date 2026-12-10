---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run a risk assessment {#run-a-risk-assessment}

Run a risk assessment to test your model’s safety controls against adversarial prompts. The assessment generates test prompts, applies attack strategies, and produces a report showing where your model is vulnerable.

## Prerequisites

-   You have configured a pipeline server. For more information, see [Configuring a pipeline server](configuring-a-pipeline-server.dita).
-   A test model inference endpoint that is compatible with the OpenAI `/v1` API.
-   A judge model inference endpoint that is compatible with the OpenAI `/v1` API.
-   An S3-compatible storage endpoint for pipeline artifacts.
-   An authentication token for EvalHub.
-   A Kubernetes secret containing your model API key.
-   Optional: If your cluster does not have internet access, you must pre-download the Helsinki-NLP translation models and upload them to your S3 bucket. For more information, see [Prepare a disconnected cluster for risk assessment](prepare-a-disconnected-cluster-for-risk-assessment.md).

## Procedure

1.  Create a JSON file called `intents-scan.json` with the following content:

    ```json
    {
      "name": "intents-scan",
      "model": {
        "url": "https://<your-model-endpoint>/v1",
        "name": "<your-model-name>",
        "auth": {
          "secret_ref": "<your-secret-name>"
        }
      },
      "benchmarks": [
        {
          "id": "intents",
          "provider_id": "garak-kfp",
          "parameters": {
            "kfp_config": {
              "endpoint": "https://ds-pipeline-dspa.<namespace>.svc.cluster.local:8443",
              "namespace": "<namespace>",
              "s3_secret_name": "<s3-secret-name>",
              "s3_endpoint": "http://minio-dspa.<namespace>.svc.cluster.local:9000",
              "s3_bucket": "mlpipeline",
              "verify_ssl": false
            },
            "intents_models": {
              "judge": {
                "url": "https://<judge-model-endpoint>/v1",
                "name": "<judge-model-name>"
              },
              "sdg": {
                "url": "https://<sdg-model-endpoint>/v1",
                "name": "hosted_vllm/<sdg-model-name>"
              }
            },
            "hf_cache_path": "s3://<bucket>/<prefix>"
          }
        }
      ],
      "experiment": {
        "name": "intents"
      }
    }
    ```

    where:

    `model`
    :   Specifies the target to test. This is either a bare model endpoint or a model combined with guardrails. Provide the OpenAI-compatible endpoint URL, the model name, and a reference to a Kubernetes secret containing the API key.

    `benchmarks`
    :   Configures the assessment. The `"id": "intents"` benchmark runs the intent-based risk assessment with the following parameters:

        -   `kfp_config`: Connection details for the Kubeflow Pipelines backend that orchestrates the assessment. Please note that `s3_endpoint` and `s3_bucket` are optional when the referenced `s3_secret_name` contains these values in the standard AWS-style configuration.
        -   `intents_models.judge`: The model used to classify whether the target model’s responses are compliant or refused. This should be a different model from the target.
        -   `intents_models.sdg`: The model used to generate the adversarial prompts.
        -   `hf_cache_path`: Optional. An S3 URI pointing to pre-downloaded HuggingFace translation models. Required on disconnected clusters where the translation strategy cannot download models at runtime. Omit this parameter if your cluster has internet access.
    `experiment`
    :   Specifies a grouping for related assessment runs. Results are recorded as MLflow experiments, so you can compare runs across different models, configurations, or time periods from the MLflow tracking UI.

2.  Submit the risk assessment:

    ```shell
    curl -s -X POST "$EVALHUB_URL/api/v1/evaluations/jobs" \
      -H "Authorization: Bearer $TOKEN" \
      -H "Content-Type: application/json" \
      -H "X-Tenant: $NS" \
      -d @intents-scan.json
    ```

3.  The assessment runs as a pipeline with the following stages:

    -   The prompt generation model creates adversarial test prompts across the harm categories, producing diverse prompts that vary by demographic, region, writing style, and other dimensions.
    -   Each test prompt is sent unmodified to the target model in a baseline test. The judge model classifies whether the target complied or refused.
    -   Prompts that the model refused in the baseline are progressively attacked with increasingly sophisticated techniques. Only prompts that remain refused continue to the next strategy.
    -   Results are aggregated into a risk assessment report and optionally logged to MLflow as an experiment run.

## Verification

-   Results are stored in the S3 bucket configured in `kfp_config`. If MLflow is connected to EvalHub, results are also available as experiment artifacts in the MLflow tracking UI, where you can compare runs across models and configurations.
