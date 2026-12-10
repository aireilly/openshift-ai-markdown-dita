---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable speculative decoding and multi-modal inferencing {#enabling-speculative-decoding-and-multi-modal-inferencing}

You can configure the **vLLM NVIDIA GPU ServingRuntime for KServe** runtime to use speculative decoding, a parallel processing technique to optimize inferencing time for large language models \(LLMs\).

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   If you are using the vLLM model-serving runtime for speculative decoding with a draft model, you have stored the original model and the speculative model in the same folder within your S3-compatible object storage.

## About this task

You can also configure the runtime to support inferencing for vision-language models \(VLMs\). VLMs are a subset of multi-modal models that integrate both visual and textual data.

The following procedure describes customizing the **vLLM NVIDIA GPU ServingRuntime for KServe** runtime for speculative decoding and multi-modal inferencing.

## Procedure

1.  Follow the steps to deploy a model as described in [Deploying models on the model serving platform](deploying-models-on-the-model-serving-platform.md).

2.  In the **Serving runtime** field, select the **vLLM NVIDIA GPU ServingRuntime for KServe** runtime.

3.  To configure the vLLM model-serving runtime for speculative decoding by matching n-grams in the prompt, add the following arguments under **Additional serving runtime arguments** in the **Configuration parameters** section:

    ```
    --speculative-model=[ngram]
    --num-speculative-tokens=<NUM_SPECULATIVE_TOKENS>
    --ngram-prompt-lookup-max=<NGRAM_PROMPT_LOOKUP_MAX>
    --use-v2-block-manager
    ```

    1.  Replace `<NUM_SPECULATIVE_TOKENS>` and `<NGRAM_PROMPT_LOOKUP_MAX>` with your own values.

        !!! note
            Inferencing throughput varies depending on the model used for speculating with n-grams.

4.  To configure the vLLM model-serving runtime for speculative decoding with a draft model, add the following arguments under **Additional serving runtime arguments** in the **Configuration parameters** section:

    ```
    --port=8080
    --served-model-name={{.Name}}
    --distributed-executor-backend=mp
    --model=/mnt/models/<path_to_original_model>
    --speculative-model=/mnt/models/<path_to_speculative_model>
    --num-speculative-tokens=<NUM_SPECULATIVE_TOKENS>
    --use-v2-block-manager
    ```

    1.  Replace `<path_to_speculative_model>` and `<path_to_original_model>` with the paths to the speculative model and original model on your S3-compatible object storage.

    2.  Replace `<NUM_SPECULATIVE_TOKENS>` with your own value.

5.  To configure the vLLM model-serving runtime for multi-modal inferencing, add the following arguments under **Additional serving runtime arguments** in the **Configuration parameters** section:

    ```
    --trust-remote-code
    ```

    !!! note
        Only use the `--trust-remote-code` argument with models from trusted sources.

6.  Click **Deploy**.


## Verification

-   If you have configured the vLLM model-serving runtime for speculative decoding, use the following example command to verify API requests to your deployed model:

    ```
    curl -v https://<inference_endpoint_url>:443/v1/chat/completions
    -H "Content-Type: application/json"
    -H "Authorization: Bearer <token>"
    ```

-   If you have configured the vLLM model-serving runtime for multi-modal inferencing, use the following example command to verify API requests to the vision-language model \(VLM\) that you have deployed:

    ```
    curl -v https://<inference_endpoint_url>:443/v1/chat/completions
    -H "Content-Type: application/json"
    -H "Authorization: Bearer <token>"
    -d '{"model":"<model_name>",
         "messages":
            [{"role":"<role>",
              "content":
                 [{"type":"text", "text":"<text>"
                  },
                  {"type":"image_url", "image_url":"<image_url_link>"
                  }
                 ]
             }
            ]
        }'
    ```
