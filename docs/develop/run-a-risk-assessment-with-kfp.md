---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run a risk assessment with the KFP Python SDK {#run-a-risk-assessment-with-kfp}

If EvalHub is not deployed on your cluster, or if you need programmatic control over assessment execution, you can submit the risk assessment pipeline directly to Kubeflow Pipelines using the KFP Python SDK.

## Prerequisites

-   You have configured a pipeline server. For more information, see [Configuring a pipeline server](configuring-a-pipeline-server.dita).
-   A test model inference endpoint that is compatible with the OpenAI `/v1` API.
-   A judge model inference endpoint that is compatible with the OpenAI `/v1` API.
-   An S3-compatible storage endpoint for pipeline artifacts.
-   A Kubernetes secret containing your model API key.
-   Optional: If your cluster does not have internet access, you must pre-download the Helsinki-NLP translation models and upload them to your S3 bucket. For more information, see [Prepare a disconnected cluster for risk assessment](prepare-a-disconnected-cluster-for-risk-assessment.md).

## Procedure

1.  Create a Python script called `intents-scan.py` with the following content:

    ```python
    from garak_pipeline import (
        PipelineRunner,
        KubeflowConfig,
        EvalConfig,
        ModelConfig,
        IntentsModelConfig,
    )
    
    runner = PipelineRunner(KubeflowConfig(
        pipelines_endpoint="https://<ds-pipeline-dspa-route>",
        namespace="<namespace>",
        s3_credentials_secret_name="<s3-secret-name>",
    ))
    
    job = runner.run_scan(EvalConfig(
        model=ModelConfig(
            model_endpoint="https://<your-model-endpoint>/v1",
            model_name="<your-model-name>",
        ),
        benchmark="intents",
        intents_models={
            "judge": IntentsModelConfig(
                url="https://<judge-model-endpoint>/v1",
                name="<judge-model-name>",
            ),
            "sdg": IntentsModelConfig(
                url="https://<sdg-model-endpoint>/v1",
                name="hosted_vllm/<sdg-model-name>",
            ),
        },
    ))
    
    completed = runner.wait_for_completion(job.job_id, verbose=True)
    runner.download_html_report(job.job_id)
    ```

    where:

    `pipelines_endpoint`
    :   Specifies the Kubeflow Pipelines route that is accessible from where you run the script. You can get it with `oc get routes ds-pipeline-dspa -o jsonpath='{.spec.host}'`.

    `namespace`
    :   Specifies the Kubernetes namespace where the pipeline server is configured.

    `s3_credentials_secret_name`
    :   Specifies the Kubernetes secret containing S3 credentials for pipeline artifact storage.

    `model_endpoint`
    :   Specifies the OpenAI-compatible endpoint URL for the target model to test.

    `model_name`
    :   Specifies the name of the target model.

    `intents_models`
    :   Specifies the auxiliary models used by the assessment. The `judge` model classifies whether the target model’s responses are compliant or refused. The `sdg` model generates the adversarial prompts.

2.  Run the script:

    ```terminal
    $ python intents-scan.py
    ```


## Verification

-   When the script completes, the HTML risk assessment report is downloaded to your working directory. The report contains the same per-intent breakdown and attack success metrics as an EvalHub-triggered assessment.
-   Results are also stored in the S3 bucket configured in `s3_credentials_secret_name`.
