---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
prodname: Red Hat OpenShift AI
vrm-version: 3.6
---

# Send inference requests to multimodal models on OpenShift AI {#GUID-f93c7c2b-b0da-4f57-9c60-7dcde0ef750e .task}

Send requests to deployed multimodal models by using their OpenAI-compatible inference endpoints.

## Prerequisites

-   The model deployment has reached Ready status in OpenShift AI.
-   You know the inference endpoint URL and the model name.
-   You can authenticate to the endpoint if authentication is enabled.
-   The `jq` and `base64` commands are installed if you use the image-generation example.

## About this task

!!! important
    vLLM-Omni model serving is a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements and might not be functionally complete. Red Hat does not recommend using Technology Preview features in production. For more information, see [Technology Preview Features - Scope of Support](https://access.redhat.com/support/offerings/techpreview/).

Replace `INFERENCE_BASE_URL` and `MODEL_NAME` in the examples with the values for your deployment. Add the authorization header required by your OpenShift AI configuration when you send a request.

OpenShift Routes use a 30-second default timeout. Increase the InferenceService Route timeout for long-lived streaming requests or large requests.

In the deployment project, run `oc annotate isvc <name> haproxy.router.openshift.io/timeout=660s`.

## Procedure

1.  Verify that the deployment is healthy and exposes the model:

    1.  Check the health endpoint:

        ```bash
        INFERENCE_BASE_URL="https://<your-inference-endpoint>"
        curl "${INFERENCE_BASE_URL}/health"
        ```

    2.  List available models:

        ```bash
        curl "${INFERENCE_BASE_URL}/v1/models"
        ```

2.  Send a request that matches your model workload:

    -   **For text-to-speech using Qwen3-TTS:**

        ```bash
        MODEL_NAME="Qwen/Qwen3-TTS-12Hz-1.7B-CustomVoice"
        curl -X POST "${INFERENCE_BASE_URL}/v1/audio/speech" \
          -H "Content-Type: application/json" \
          --data-binary @- \
          --output speech.wav <<EOF
        {
          "model": "${MODEL_NAME}",
          "input": "Hello, this is a test.",
          "response_format": "wav"
        }
        EOF
        ```

    -   **For text-to-speech using Voxtral-TTS:**

        ```bash
        MODEL_NAME="mistralai/Voxtral-4B-TTS-2603"
        VOICE_NAME="cheerful_female"
        curl -X POST "${INFERENCE_BASE_URL}/v1/audio/speech" \
          -H "Content-Type: application/json" \
          --data-binary @- \
          --output speech.wav <<EOF
        {
          "model": "${MODEL_NAME}",
          "input": "Hello, this is a test.",
          "voice": "${VOICE_NAME}",
          "response_format": "wav"
        }
        EOF
        ```

        Use a voice preset listed for the model.

    -   **For text-to-speech using OmniVoice:**

        ```bash
        MODEL_NAME="k2-fsa/OmniVoice"
        curl -X POST "${INFERENCE_BASE_URL}/v1/audio/speech" \
          -H "Content-Type: application/json" \
          --data-binary @- \
          --output speech.wav <<EOF
        {
          "model": "${MODEL_NAME}",
          "input": "Hello, this is a test.",
          "response_format": "wav"
        }
        EOF
        ```

        OmniVoice uses an automatic voice when you omit the `voice` field.

    -   **For image generation using FLUX.2-klein-4B:**

        ```bash
        MODEL_NAME="black-forest-labs/FLUX.2-klein-4B"
        curl -X POST "${INFERENCE_BASE_URL}/v1/images/generations" \
          -H "Content-Type: application/json" \
          --data-binary @- \
          --output image-response.json <<EOF
        {
          "model": "${MODEL_NAME}",
          "prompt": "A red panda reading a book",
          "n": 1,
          "size": "1024x1024",
          "response_format": "b64_json"
        }
        EOF
        jq -r '.data[0].b64_json' image-response.json | base64 --decode > output.png
        ```

    -   **For multimodal chat using Qwen3-Omni:**

        ```bash
        MODEL_NAME="Qwen/Qwen3-Omni-30B-A3B-Instruct"
        curl -X POST "${INFERENCE_BASE_URL}/v1/chat/completions" \
          -H "Content-Type: application/json" \
          --data-binary @- <<EOF
        {
          "model": "${MODEL_NAME}",
          "messages": [
            {
              "role": "user",
              "content": "Describe multimodal inference in one sentence."
            }
          ],
          "modalities": ["text"]
        }
        EOF
        ```


    {.choices}
3.  Verify the response:

    -   Text-to-speech requests write audio to `speech.wav`.
    -   Image-generation requests write the decoded image to `output.png`.
    -   Chat requests return completion text in `choices[0].message.content`.

## Verification

The deployed model returns output for its supported workload.

<related-links>
&#10;    <link format="markdown" href="rhoai-tested-multimodal-model-configurations.md"/>&#10;    <link href="rhoai-deploy-vllm-omni.md" format="markdown">&#10;      <linktext>Deploy multimodal models with vLLM-Omni on OpenShift AI</linktext>&#10;    </link>&#10;  
</related-links>
