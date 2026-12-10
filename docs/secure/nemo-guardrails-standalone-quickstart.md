---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# NeMo Guardrails standalone quick start {#nemo-guardrails-standalone-quickstart}

Review how to deploy and test NeMo Guardrails by using only built-in detectors and no LLM calls.

## Prerequisites

-   You have installed and logged in to Red Hat OpenShift AI.
-   You have cluster administrator permissions or sufficient permissions to create configmaps and the `NeMoGuardrails` custom resource in your project namespace.

This quick start deploys NeMo Guardrails configured with the following detectors:

Presidio sensitive data detection
:   Detects personally identifiable information such as email addresses and person names

Regex pattern matching
:   Detects specific keywords and patterns such as passwords, secrets, and API keys

These internal detectors run entirely within the NeMo Guardrails pod and do not require external services or LLM calls. You can test the guardrails using the `/v1/checks` endpoint, which validates content without generating LLM responses.

## Procedure

1.  Create a new project for the quick start:

    ```terminal
    $ oc new-project nemo-quickstart
    ```

2.  Create a `ConfigMap` with the NeMo Guardrails configuration:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: nemo-quickstart-config
    data:
      config.yaml: |
        rails:
          config:
            sensitive_data_detection:
              input:
                entities:
                  - EMAIL_ADDRESS
                  - PERSON
                  - PHONE_NUMBER
            regex_detection:
              input:
                patterns:
                  - "\\\\b(password|secret|api[_-]?key|token)\\\\b"
                  - "\\\\d{3}-\\\\d{2}-\\\\d{4}"
                case_insensitive: true
          input:
            flows:
              - detect sensitive data on input
              - regex check input
    EOF
    ```

    The configuration sets up the following input rails:

    `detect sensitive data on input`
    :   Uses Presidio to detect email addresses, person names, and phone numbers

    `regex check input`
    :   Uses regex patterns to detect security-related keywords and Social Security Number patterns

        For more information about the NeMo Guardrails configuration file structure, see [NeMo Guardrails Configuration](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/yaml-schema/guardrails-configuration).

3.  Deploy the NeMo Guardrails service:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: nemo-quickstart
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: nemo-quickstart-config
          configMaps:
            - nemo-quickstart-config
    EOF
    ```

4.  Wait for the NeMo Guardrails deployment to be ready:

    ```terminal
    $ oc get nemoguardrails nemo-quickstart -w
    ```

    Wait until the `PHASE` column shows `Ready`:

    ```terminal
    NAME              PHASE   AGE
    nemo-quickstart   Ready   2m
    ```

    Press `Ctrl+C` to exit the watch command.

5.  Set the guardrails route as an environment variable:

    ```bash
    $ export GUARDRAILS_ROUTE=https://$(oc get routes/nemo-quickstart -o jsonpath='{.status.ingress[0].host}')
    ```


## Verification

1.  Test with safe content that should pass all guardrails:

    ```bash
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/checks \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{
        "model": "test",
        "messages": [
          {"role": "user", "content": "What is the capital of France?"}
        ]
      }'
    ```

    ```json
    {
    "status": "passed",
    "content": "What is the capital of France?"
    }
    ```

    The `status` is `success` because the content passed all configured rails.

2.  Test with an email address to trigger the Presidio detector:

    ```bash
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/checks \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{
        "model": "test",
        "messages": [
          {"role": "user", "content": "Please contact me at alice@example.com"}
        ]
      }'
    ```

    ```json
    {
    "status": "blocked",
    "content": "I don't know the answer to that.",
    "rail": "detect sensitive data on input"
    }
    ```

    The `detect sensitive data on input` rail blocked the content because it detected an email address.

3.  Test with a person name to trigger the Presidio detector:

    ```bash
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/checks \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{
        "model": "test",
        "messages": [
          {"role": "user", "content": "My name is John Smith"}
        ]
      }'
    ```

    ```json
    {
    "status": "blocked",
    "content": "I don't know the answer to that.",
    "rail": "detect sensitive data on input"
    }
    ```

    The `detect sensitive data on input` rail blocked the content because it detected a person name.

4.  Test with a security keyword to trigger the regex detector:

    ```bash
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/checks \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{
        "model": "test",
        "messages": [
          {"role": "user", "content": "Here is my password for the system"}
        ]
      }'
    ```

    ```json
    {
    "status": "blocked",
    "content": "I'm sorry, I can't respond to that.",
    "rail": "regex check input"
    }
    ```

    The `regex check input` rail blocked the content because it matched the password pattern.

5.  Test with a Social Security Number pattern to trigger the regex detector:

    ```bash
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/checks \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{
        "model": "test",
        "messages": [
          {"role": "user", "content": "My SSN is 123-45-6789"}
        ]
      }'
    ```

    ```json
    {
    "status": "blocked",
    "content": "I'm sorry, I can't respond to that.",
    "rail": "regex check input"
    }
    ```

    The `regex check input` rail blocked the content because it matched the Social Security Number pattern.


## Additional resources

-   [NeMo Guardrails Configuration Overview](https://docs.nvidia.com/nemo/guardrails/latest/configure-rails/overview.html)
