---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a basic NeMo Guardrails deployment {#configuring-nemo-guardrails-basic-deployment}

Start with a minimal configuration that uses built-in detectors for sensitive data.

## Procedure

1.  Create a `ConfigMap` with a simple NeMo Guardrails configuration.

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: nemo-simple-config
    data:
      config.yaml: |
        models:
          - type: main
            engine: openai
            model: "<model_name>"
            parameters
              base_url: "<model_predictor_url>"
              api_key: "<model_api_key>"
        rails:
          config:
            sensitive_data_detection:
              input:
                entities:
                  - EMAIL_ADDRESS
                  - PERSON
              output:
                entities:
                  - PERSON
          input:
            flows:
              - detect sensitive data on input
          output:
            flows:
              - detect sensitive data on output
      rails.co: |
        # Using built-in sensitive data detection rails
    EOF
    ```

    where:

    `<model_name>`
    :   Specifies the name of your deployed model, for example, `phi3`.

    `<model_predictor_url>`
    :   Specifies the internal service URL for your model predictor, for example, [`https://phi3-predictor.model-namespace.svc.cluster.local:8443/v1`](https://phi3-predictor.model-namespace.svc.cluster.local:8443/v1). Note that the URL must end in `/v1`.

    `<models_api_key>`
    :   \(optional\) Specifies the API key that NeMo Guardrails can use when communicating with your model. If you do not want to store your API key in plain text, see [Authentication methods](choosing-authentication-method.md).

    `models.engine`
    :   Specifies the engine type. Set to `openai` if you are serving your model via vLLM.

    `rails.config.sensitive_data_detection`
    :   Configures Presidio-based detection for personally identifiable information.

    `rails.input.flows`
    :   Specifies the list of rail flows to execute on user input.

    `rails.output.flows`
    :   Specifies the list of rail flows to execute on model output.

    `rails.co`
    :   Specifies the Colang file that defines custom rail flows. An empty file is sufficient when using only built-in rails.

        For more information about the NeMo Guardrails configuration file structure, see [NeMo Guardrails Configuration](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/yaml-schema/guardrails-configuration).

2.  Create the NeMo Guardrails custom resource:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: nemo-simple
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: nemo-simple-config
          configMaps:
            - nemo-simple-config
    EOF
    ```

    where:

    `security.opendatahub.io/enable-auth`
    :   Enables Kubernetes role-based authentication for the NeMo Guardrails route. If enabled, only users with `view` access to services in the NeMo Guardrails namespace have access to the server.

    `spec.nemoConfigs`
    :   Lists configurations to load. Each configuration can reference multiple `ConfigMaps`.

3.  Wait for the deployment to be ready:

    ```terminal
    $ oc get nemoguardrails nemo-simple -w
    ```

    Wait until the `PHASE` column shows `Ready`, then press `Ctrl+C` to exit.


## Verification

1.  Test the simple configuration:

    ```bash
    $ GUARDRAILS_ROUTE=https://$(oc get routes/nemo-simple -o jsonpath='{.status.ingress[0].host}')
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{"model": "<model_name>", "messages":[{"role":"user","content":"What is the capital of France?"}]}'
    ```

    The response should include the LLM’s answer.

    !!! note
        This step requires an external route. If you set `spec.exposeRoute` to `false`, the `oc get routes` command fails because no route exists. Send requests to the internal service address instead, as described in [deploy-nemo-guardrails-without-an-external-route.md](deploy-nemo-guardrails-without-an-external-route.md).

2.  Test the sensitive data detection:

    ```bash
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{"model": "<model_name>", "messages":[{"role":"user","content":"My email is user@example.com"}]}'
    ```

    The request should be blocked with a message indicating that sensitive data was detected.

    !!! note
        The NeMo Guardrails `/v1/chat/completions` endpoint is not a transparent proxy. Depending on your configuration, NeMo Guardrails might modify, drop, or overwrite user request parameters and the model response payload.

        If you require transparent handling of request and response payloads or more advanced inference features such as tool calling, you can separate inference and guardrailing into discrete steps. This can be done by using individual requests to your model inference endpoint and NeMo Guardrails' `/v1/guardrails/checks` endpoint.


## Additional resources

-   [NeMo Guardrails Library Configuration Overview](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/configure-rails)
-   [NeMo Guardrails Configuration](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/yaml-schema/guardrails-configuration#basic-configuration)
