---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use custom chat templates with AI Inference and Podman {#tools-using-custom-chat-templates-with-models}

You can use chat templates in Red Hat AI Inference to control how conversations and tool calls are formatted when inference serving a language model. You can use default templates provided with the model or mount custom templates for specialized tool calling formats.

## Prerequisites

-   You have installed Podman or Docker.
-   You have deployed Red Hat AI Inference on a host that has one or more AI Accelerators configured.
-   You are inference serving a model that supports chat templates.
-   You have a Hugging Face account and have generated a Hugging Face access token.
-   You have configured SELinux to allow device access if your system has SELinux enabled.
-   You have created a `rhaii-cache/` folder for mounting as a volume in the container and have adjusted the container permissions so that the container can use it.
-   You are familiar with the [Jinja2 template syntax](https://jinja.palletsprojects.com/en/stable/templates/) and have created the custom chat template for the model.

## About this task

!!! note
    If you don’t need a custom template, you can inference serve the model referencing the appropriate template that is included in the AI Inference container image. The chat templates in the [vLLM repository examples folder](https://github.com/vllm-project/vllm/tree/main/examples) are included in the AI Inference container images at `/opt/app-root/template/` by default.

Different models require different specific tool calling parameters and combinations of template and parser settings. The default chat template is set in the `chat_template` field in `tokenizer_config.json` file in the model repository. Not all models include a default chat template. If the model supports chat templates and does not provide a template, you must create or mount a custom template.

For more information about vLLM tool calling configuration, see [Tool calling](https://docs.vllm.ai/en/latest/features/tool_calling/?h=tool_choice).

## Procedure

1.  Create the `model/` folder and download the model into it. For example, clone the Llama-3.2-1B-Instruct-FP8 model from Hugging Face:

    ```terminal
    $ mkdir -p model && huggingface-cli download RedHatAI/Llama-3.2-1B-Instruct-FP8 --local-dir model
    ```

2.  Create a custom template file for the Llama-3.2-1B-Instruct-FP8 model and add it to the model folder. For example:

    ```terminal
    $ curl -o model/custom_tool_chat_template_llama3.2_json.jinja \
    https://raw.githubusercontent.com/<CUSTOM_TEMPLATE_REPOSITORY>/custom_tool_chat_template_llama3.2_json.jinja
    ```

3.  Mount the `model/` folder and specify the template path when starting AI Inference:

    ```terminal
    $ podman run --rm -it \
    --userns=keep-id:uid=1001 \
    --device nvidia.com/gpu=all \
    --security-opt=label=disable \
    --shm-size=4g -p 8000:8000 \
    -e HF_HUB_OFFLINE=1 \
    -e TRANSFORMERS_OFFLINE=1 \
    -v ./model:/opt/app-root/model:z \
    -v ./rhaii-cache:/opt/app-root/src/.cache:Z \
    registry.redhat.io/rhaii/vllm-cuda-rhel9:3.5.0 \
    --model /model \
    --chat-template /opt/app-root/model/custom_tool_chat_template_llama3.2_json.jinja \
    --enable-auto-tool-choice \
    --tool-call-parser=llama3_json \
    --served-model-name RedHatAI/Llama-3.2-1B-Instruct-FP8 \
    --tensor-parallel-size 2
    ```

    !!! note
        The `--tool-call-parser` flag determines how AI Inference parses tool calls from the model output. The `--enable-auto-tool-choice` flag starts the server with automatic tool calling enabled.


## Verification

1.  Verify that AI Inference started successfully with your custom template. For example:

    ```terminal
    $ podman logs 2be60021cf8d | grep -i "chat template"
    ```

2.  Test the chat template with a simple API request to verify that the custom template is being used correctly. For example:

    ```terminal
    $ curl http://127.0.0.1:8000/v1/chat/completions \
      -H "Content-Type: application/json" \
      -d '{
        "model": "RedHatAI/Llama-3.2-1B-Instruct-FP8",
        "messages": [
          {
            "role": "user",
            "content": "What is the weather like in Dublin today?"
          }
        ],
        "tools": [
          {
            "type": "function",
            "function": {
              "name": "get_weather",
              "description": "Return the weather for a city.",
              "parameters": {
                "type": "object",
                "properties": {
                  "city": { "type": "string" }
                },
                "required": ["city"]
              }
            }
          }
        ],
        "tool_choice": "auto",
        "max_tokens": 256
      }' | jq
    ```

    !!! note
        The example output below shows the tool call information in the `content` field as a JSON string. Different parsers and chat templates may format tool calling responses differently. Some configurations return tool calls in the `tool_calls` array following the OpenAI API format, while others may include the tool call data in the message content.

    **Example output**

    ```json
    {
      "id": "chatcmpl-8bf4da937fad4917b5dbccbf458716ce",
      "object": "chat.completion",
      "created": 1764324023,
      "model": "RedHatAI/Llama-3.2-1B-Instruct-FP8",
      "choices": [
        {
          "index": 0,
          "message": {
            "role": "assistant",
            "content": "{\"type\": \"function\", \"function\": {\"name\": \"get_weather\", \"parameters\": {\"type\": \"object\", \"properties\": {\"city\": \"Dublin\"}}}",
            "refusal": null,
            "annotations": null,
            "audio": null,
            "function_call": null,
            "tool_calls": [],
            "reasoning_content": null
          },
          "logprobs": null,
          "finish_reason": "stop",
          "stop_reason": 128008,
          "token_ids": null
        }
      ],
      "service_tier": null,
      "system_fingerprint": null,
      "usage": {
        "prompt_tokens": 241,
        "total_tokens": 278,
        "completion_tokens": 37,
        "prompt_tokens_details": null
      },
      "prompt_logprobs": null,
      "prompt_token_ids": null,
      "kv_transfer_params": null
    }
    ```
