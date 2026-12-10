---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure Hugging Face classifier guardrails {#classifying-content-with-huggingface-models}

You can configure the `hf_classifier` rail to use pre-trained Hugging Face text classification models as content guardrails for your LLM. Supported classification models are `AutoModelForSequenceClassification` and `AutoModelForTokenClassification`.

## Prerequisites

-   You have installed and logged in to Red Hat OpenShift AI.
-   You have cluster administrator permissions or enough permissions to create `ConfigMaps`, secrets, and the `NeMoGuardrails` custom resource in your project namespace.
-   If you use remote engines such as `vllm`, `kserve`, or `fms`, you have an accessible inference endpoint serving the Hugging Face classifier model.

## About this task

The `hf_classifier` rail evaluates content on input, output, and retrieval flows against named classifiers that you define in your NeMo Guardrails configuration.

You can run classifier models locally in the NeMo Guardrails container or connect to remote inference servers.

The `hf_classifier` rail supports the following backend engines:

`local`
:   Runs a Hugging Face Transformers pipeline in-process in the NeMo Guardrails container.

`vllm`
:   Sends classification requests to a vLLM classify endpoint for remote inference.

`kserve`
:   Sends classification requests to a KServe v1 predict endpoint.

`fms`
:   Sends classification requests to an IBM FMS guardrails-detectors endpoint.

## Procedure

1.  Create a `ConfigMap` that defines named classifiers under `rails.config.hf_classifier` and activates the corresponding `hf classifier` flows.

    The following example configures two classifiers: a local Named Entity Recognition classifier for detecting person names in user input, and a remote KServe-served prompt injection classifier for detecting prompt injection attacks in both input and output. The `vllm` and `fms` engines follow the same remote pattern as `kserve` in terms of NeMo configuration.

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: nemo-hf-classifier-config
    data:
      config.yaml: |
        models:
          - type: main
            engine: openai
            model: <model_name>
            api_key_env_var: <model_api_key_env_var_name>
            parameters:
              base_url: "<model_predictor_url>"
        rails:
          config:
            hf_classifier:
              named_entity_recognition:
                engine: local
                model: dslim/distilbert-NER
                task: token-classification
                threshold: 0.7
                blocked_labels:
                  - "PER"
              prompt_injection_detection:
                engine: kserve
                model: protectai/deberta-v3-base-prompt-injection
                base_url: https://prompt-injection-predictor.example.com
                threshold: 0.5
                blocked_labels:
                  - "1"
          input:
            flows:
              - hf classifier check input \$classifier=named_entity_recognition
              - hf classifier check input \$classifier=prompt_injection_detection
          output:
            flows:
              - hf classifier check output \$classifier=prompt_injection_detection
      rails.co: |
        # Using HuggingFace classifier rails
    EOF
    ```

    where:

    `<model_name>`
    :   Specifies the name of your deployed main model.

    `<model_predictor_url>`
    :   Specifies the internal service URL for your main model predictor, for example, `https://my-model-predictor.model-namespace.svc.cluster.local:8443/v1`. The URL must end in `/v1`.

    `rails.config.hf_classifier`
    :   Defines named classifiers. Each key under `hf_classifier` is a classifier name that you reference in flow definitions.

    `engine`
    :   Specifies the backend engine for the classifier. You must set this parameter to `local`, `vllm`, `kserve`, or `fms`.

    `model`
    :   Specifies the Hugging Face model ID or path for the classifier. You must set this parameter.

    `threshold`
    :   Specifies the minimum confidence score that triggers blocking. Values range from 0.0 to 1.0. The default value is `0.5`.

    `blocked_labels`
    :   Specifies a list of classification labels that trigger blocking when the confidence score exceeds the threshold.

    `rails.input.flows`
    :   Specifies the list of input rail flows. Use the syntax `hf classifier check input $classifier=<classifier_name>` to activate a named classifier on user input.

    `rails.output.flows`
    :   Specifies the list of output rail flows. Use the syntax `hf classifier check output $classifier=<classifier_name>` to activate a named classifier on model output.

        For the `local` engine, you can also configure the following parameters:

    `task`
    :   Specifies the Hugging Face pipeline task type. Set to `text-classification` or `token-classification`. The default value is `text-classification`.

    `parameters`
    :   Specifies keyword arguments forwarded to the Hugging Face Transformers pipeline constructor.

        For the `vllm`, `kserve`, and `fms` remote engines, you can also configure the following parameters:

    `base_url`
    :   Specifies the URL of the remote inference server. You must set this parameter for remote engines.

    `api_key_env_var`
    :   Specifies the name of the environment variable that has the API key for authentication with the remote server.

    `parameters.timeout`
    :   Specifies the request timeout in seconds. The default value is `30.0`.

    `parameters.verify_ssl`
    :   Specifies whether to verify SSL certificates for the remote connection. The default value is `true`.

    `parameters.ca_cert`
    :   Specifies the file path to the CA certificate for TLS verification.

    `parameters.client_cert`
    :   Specifies the file path to the client certificate for mutual TLS authentication.

    `parameters.client_key`
    :   Specifies the file path to the client private key for mutual TLS authentication.

        To apply classifiers to retrieved content from knowledge bases, add flows to the `rails.retrieval.flows` section by using the syntax `hf classifier check retrieval $classifier=<classifier_name>`.

        !!! important
            If your NeMo Guardrails configuration uses Colang 2.x, you must add the following import statement to the `rails.co` content in your `ConfigMap`:

            ```text
            import nemoguardrails.library.hf_classifier
            ```

            This import is not required for the default Colang version.

2.  Create the NeMo Guardrails custom resource \(CR\) to deploy the service with the Hugging Face classifier configuration:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: nemo-hf-classifier
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: nemo-hf-classifier-config
          configMaps:
            - nemo-hf-classifier-config
      env:
        - name: <model_api_key_env_name>
          valueFrom:
            secretKeyRef:
              name: api-token-secret
              key: token
    EOF
    ```

3.  Monitor the deployment until it is ready:

    ```terminal
    $ oc get nemoguardrails nemo-hf-classifier -w
    ```

    Wait until the `PHASE` column shows `Ready`, then press `Ctrl+C` to exit.


## Verification

-   Test the Hugging Face classifier rails by sending a request to the guardrails endpoint:

    ```bash
    $ GUARDRAILS_ROUTE=https://$(oc get routes/nemo-hf-classifier -o jsonpath='{.status.ingress[0].host}')
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{"model": "<model_name>", "messages":[{"role":"user","content":"What is the capital of France?"}]}'
    ```

    If a classifier detects a blocked label that exceeds the configured threshold, the response has the message "I’m sorry, I cannot respond to that." and NeMo Guardrails blocks the request. If the input passes all configured classifiers, the LLM generates a normal response.

    !!! note
        When `enable_rails_exceptions` is enabled in your NeMo Guardrails configuration, blocked input raises an `InputRailException` and blocked output raises an `OutputRailException` instead of returning the default blocked message. For retrieval rails, the `hf_classifier` clears all retrieved chunks from the context when a blocked label is detected. When streaming is enabled, output rails check the accumulated response after the stream completes.


## Additional resources

-   [Mitigating Prompt Injection by using a Hugging Face Prompt Injection detector](mitigating-prompt-injection-by-using-a-hugging-face-prompt-injection-detector.md)
-   [Configuring NeMo Guardrails basic deployment](configuring-nemo-guardrails-basic-deployment.md)
