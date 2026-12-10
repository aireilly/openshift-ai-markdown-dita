---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure NeMo Guardrails with API key secrets {#configuring-nemo-guardrails-with-api-key-secrets}

Configure NeMo Guardrails to reference API keys from Kubernetes secrets using environment variables. Create a ConfigMap that specifies the API key environment variable name and a NemoGuardrails custom resource that maps the variable to your secret.

## About this task

The procedure uses the minimal configuration for NeMo Guardrails basic deployment.

## Procedure

1.  Create a `ConfigMap` with a NeMo Guardrails configuration, containing `models.api_key_env_var`:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: nemo-authenticated-config
    data:
      config.yaml: |
        models:
          - type: main
            engine: openai
            model: "<model_name>"
            api_key_env_var: "<model_api_key_env_var>"
            parameters:
              base_url: "<model_predictor_url>"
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

    `models.api_key_env_var`
    :   Specifies the environment variable that contains the API key that NeMo Guardrails uses when communicating with your model.

2.  Create the NeMo Guardrails custom resource, specifying an `spec.env`:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: nemo-authenticated
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: nemo-authenticated-config
          configMaps:
            - nemo-authenticated-config
      env:
        - name: "<model_api_key_env_var>"
          valueFrom:
            secretKeyRef:
              name: api-token-secret
              key: token
    EOF
    ```

    where:

    `spec.env`
    :   Specifies the environment variables inside the NeMo Guardrails pod. This is the `api-token-secret` created in [Set up authentication using a generic token](setting-up-authentication-using-a-generic-token.md) or [Set up authentication using a service account token](setting-up-authentication-using-a-service-account-token.md).

3.  Wait for the deployment to be ready:

    ```terminal
    $ oc get nemoguardrails nemo-authenticated -w
    ```

    Wait until the `PHASE` column shows `Ready`, then press `Ctrl+C` to exit.


## Verification

1.  Test the configuration:

    ```bash
    $ GUARDRAILS_ROUTE=https://$(oc get routes/nemo-authenticated -o jsonpath='{.status.ingress[0].host}')
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{"model": "<model_name>", "messages":[{"role":"user","content":"What is the capital of France?"}]}'
    ```

    A response including the LLM’s answer demonstrates successful authentication to the LLM.


## Additional resources

-   [NeMo Guardrails Library Configuration Overview](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/configure-rails)
-   [NeMo Guardrails Configuration](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/yaml-schema/guardrails-configuration#basic-configuration)
