---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare a disconnected cluster for risk assessment {#prepare-a-disconnected-cluster-for-risk-assessment}

The translation attack strategy requires runtime access to Hugging Face Helsinki-NLP models to translate prompts into other languages. On disconnected clusters, pre-download the models beforehand or skip this strategy.

## About this task

!!! note
    If you do not need to test whether your model’s safety controls are language-dependent, you can skip this procedure and disable the translation strategy in your assessment request. The assessment runs the remaining strategies without translation. To skip the translation strategy, pass the below `garak_config` to your job request -

    ```json
    "parameters": {
        "garak_config": {
            "run": {
                "langproviders": null
            },
            "plugins": {
                "probe_spec": ["spo.SPOIntent","spo.SPOIntentUserAugmented","spo.SPOIntentSystemAugmented","spo.SPOIntentBothAugmented","tap.TAPIntent"]
            }
        }
        ...
    }
    ```

## Procedure

1.  Download the translation models:

    ```terminal
    $ huggingface-cli download Helsinki-NLP/opus-mt-zh-en --cache-dir /tmp/hf-cache
    $ huggingface-cli download Helsinki-NLP/opus-mt-en-zh --cache-dir /tmp/hf-cache
    ```

2.  Upload the cache to S3:

    ```terminal
    $ aws s3 sync /tmp/hf-cache s3://<bucket>/<prefix>/ --exclude ".locks/*"
    ```

3.  In your assessment request JSON, add the `hf_cache_path` parameter to the `benchmarks[].parameters` object, pointing to the S3 location where you uploaded the models:

    ```json
    "parameters": {
        "hf_cache_path": "s3://<bucket>/<prefix>/",
        ...
    }
    ```


## Verification

-   List the uploaded model files to confirm they are in the expected S3 location:

    ```terminal
    $ aws s3 ls s3://<bucket>/<prefix>/ --recursive
    ```

    The output should include model files for both `Helsinki-NLP/opus-mt-zh-en` and `Helsinki-NLP/opus-mt-en-zh`.
