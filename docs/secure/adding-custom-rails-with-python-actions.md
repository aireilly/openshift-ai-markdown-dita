---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add custom rails with Python actions {#adding-custom-rails-with-python-actions}

Extend the configuration with custom rails that implement your specific business logic by using Python actions. The following example demonstrates a custom rail that checks message length.

## Procedure

1.  Create a `ConfigMap` with custom rails:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: nemo-custom-config
    data:
      config.yaml: |
        models:
          - type: main
            engine: openai
            model: "<model_name>"
            parameters:
              base_url: "<model_predictor_url>"
        rails:
          input:
            flows:
              - check message length
      rails.co: |
        define flow check message length
          \$length_result = execute check_message_length
          if \$length_result == "blocked_too_long"
            bot inform message too long
            stop
          if \$length_result == "warning_long"
            bot warn message long
    
        define bot inform message too long
          "Please keep your message under 100 words for better assistance."
    
        define bot warn message long
          "That's quite detailed! I'll help as best I can."
    
      actions.py: |
        from typing import Optional
        from nemoguardrails.actions import action
    
        @action(is_system_action=True)
        async def check_message_length(context: Optional[dict] = None) -> str:
            """Check if user message is within acceptable length limits."""
            user_message = context.get("user_message", "")
            word_count = len(user_message.split())
            MAX_WORDS = 100
            if word_count > MAX_WORDS:
                return "blocked_too_long"
            elif word_count > MAX_WORDS * 0.8:
                return "warning_long"
            return "allowed"
    EOF
    ```

    where:

    `rails.input.flows`
    :   Specifies the custom flow `check message length` to execute on user input.

    `rails.co`
    :   Defines the Colang flow that orchestrates the execution of the Python action. The flow executes the `check_message_length` action and responds based on the result. For more information about defining flows in Colang, see [Defining Flows in Colang](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/colang/colang-2/language-reference/defining-flows).

    `actions.py`
    :   Implements the custom Python action decorated with `@action(is_system_action=True)`. The action accesses the `user_message` from the context and returns different values based on the word count. For more information about creating Python actions, see [Python Actions](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/colang/colang-2/language-reference/python-actions). For information about context variables available to actions, see [Action Parameters](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/actions/action-parameters).

2.  Update the NeMo Guardrails custom resource \(CR\) to use the custom configuration:

    ```terminal
    $ oc patch nemoguardrails nemo-simple --type=merge -p '
    spec:
      nemoConfigs:
        - name: nemo-custom-config
          configMaps:
            - nemo-custom-config
    '
    ```

    The NeMo Guardrails service automatically redeploys when the configuration changes.

3.  Wait for the deployment to be ready:

    ```terminal
    $ oc get nemoguardrails nemo-simple -w
    ```

    Wait until the `PHASE` column shows `Ready`, then press `Ctrl+C` to exit.


## Verification

-   Test the custom rail with a message that exceeds 100 words:

    ```bash
    $ GUARDRAILS_ROUTE=https://$(oc get routes/nemo-simple -o jsonpath='{.status.ingress[0].host}')
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{"model": "<model_name>", "messages":[{"role":"user","content":"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium."}]}'
    ```

    NeMo Guardrails blocks the request with the message "Please keep your message under 100 words for better assistance."
