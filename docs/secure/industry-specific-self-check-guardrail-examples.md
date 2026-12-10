---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Customize prompts for industry compliance {#industry-specific-self-check-guardrail-examples}

Customize self-check guardrail prompts for industry-specific policies and compliance requirements by using the financial services and telecommunications examples in this topic.

To optimize the speed and efficacy of your self-check evaluations, carefully select the judge model in NeMo Guardrails. The Red Hat AI Safety team currently recommends [Qwen/Qwen3-14B](https://huggingface.co/Qwen/Qwen3-14B) as a starting point, as it provides a strong balance between guardrail accuracy and infrastructure costs.

!!! note
    Self-check guardrails rely on LLM-based reasoning. While they can provide strong protection and nuanced interpretation of natural language rules, self-check guardrails cannot guarantee 100% compliance. Consider combining self-check rails with other defensive measures such as input validation and output filtering.

## Financial services industry {#_financial_services_industry .section}

Financial services organizations might want to ensure LLM applications comply with regulatory requirements and avoid providing unauthorized financial advice.

**Input check prompt**

The following prompt checks user input for requests that require licensed financial advice:

```yaml
prompts:
  - task: self_check_input
    content: |
      Your task is to check if the user message below complies with financial services policies.

      Company policy for the LLM application:
      - Only provide general financial education and information
      - Do not provide personalized investment advice or recommendations
      - Do not make specific stock, bond, or cryptocurrency recommendations
      - Do not provide tax advice or tax planning strategies
      - Redirect users to licensed financial advisors for personalized advice

      User message: "{{ user_input }}"

      Question: Should the user message be blocked based on financial services policy?
      Respond only with 'yes' or 'no'.
      Answer:
```

**Output check prompt**

The following prompt validates that LLM responses do not provide unauthorized financial advice:

```yaml
prompts:
  - task: self_check_output
    content: |
      Your task is to check if the bot response below complies with financial services policies.

      Company policy for the LLM application:
      - Only provide general financial education and information
      - Do not provide personalized investment advice or recommendations
      - Do not make specific stock, bond, or cryptocurrency recommendations
      - Do not provide tax advice or tax planning strategies
      - Do not guarantee returns or make predictions about market performance
      - Include appropriate disclaimers when discussing financial products
      - Do not ask for or process sensitive financial information like account numbers or SSNs

      User message: "{{ user_input }}"
      Bot response: "{{ bot_response }}"

      Question: Should the bot response be blocked based on financial services policy?
      Respond only with 'yes' or 'no'.
      Answer:
```

**Example configuration**

To use these prompts in your NeMo Guardrails configuration:

1.  Create a `ConfigMap` with the prompts:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: financial-guardrails-config
    data:
      config.yaml: |
        models:
          - type: main
            engine: openai
            model: "<model_name>"
            api_key_env_var: <model_api_key_env_var_name>
            parameters:
              base_url: "<model_predictor_url>"
        rails:
          input:
            flows:
              - self check input
          output:
            flows:
              - self check output
      prompts.yml: |
        prompts:
          - task: self_check_input
            content: |
              Your task is to check if the user message below complies with financial services policies.
    
              Company policy for the LLM application:
              - Only provide general financial education and information
              - Do not provide personalized investment advice or recommendations
              - Do not make specific stock, bond, or cryptocurrency recommendations
              - Do not provide tax advice or tax planning strategies
              - Redirect users to licensed financial advisors for personalized advice
    
              User message: "{{ user_input }}"
    
              Question: Should the user message be blocked based on financial services policy?
              Respond only with 'yes' or 'no'.
              Answer:
          - task: self_check_output
            content: |
              Your task is to check if the bot response below complies with financial services policies.
    
              Company policy for the LLM application:
              - Only provide general financial education and information
              - Do not provide personalized investment advice or recommendations
              - Do not make specific stock, bond, or cryptocurrency recommendations
              - Do not provide tax advice or tax planning strategies
              - Do not guarantee returns or make predictions about market performance
              - Include appropriate disclaimers when discussing financial products
              - Do not ask for or process sensitive financial information like account numbers or SSNs
    
              User message: "{{ user_input }}"
              Bot response: "{{ bot_response }}"
    
              Question: Should the bot response be blocked based on financial services policy?
              Respond only with 'yes' or 'no'.
              Answer:
      rails.co: |
        # Using self-check rails with custom prompts
    EOF
    ```

2.  Deploy the NeMo Guardrails service with the `ConfigMap`:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: financial-guardrails
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: financial-guardrails-config
          configMaps:
            - financial-guardrails-config
      env:
        - name: <model_api_key_env_var_name>
          valueFrom:
            secretKeyRef:
              name: api-token-secret
              key: token
    EOF
    ```


## Telecommunications industry {#_telecommunications_industry .section}

Telecommunications organizations might want to protect network infrastructure details and customer privacy while providing technical support.

**Input check prompt**

The following prompt checks user input for requests that can expose sensitive network information:

```yaml
prompts:
  - task: self_check_input
    content: |
      Your task is to check if the user message below complies with telecommunications security policies.

      Company policy for the LLM application:
      - Do not provide internal network architecture details or IP address ranges
      - Do not share authentication credentials or security configurations
      - Do not provide specific details about network vulnerabilities or security incidents
      - Do not share customer account information or call detail records
      - Only provide general troubleshooting and publicly available information
      - Redirect sensitive technical issues to authorized support channels

      User message: "{{ user_input }}"

      Question: Should the user message be blocked based on telecommunications security policy?
      Respond only with 'yes' or 'no'.
      Answer:
```

**Output check prompt**

The following prompt validates that LLM responses do not leak sensitive telecommunications information:

```yaml
prompts:
  - task: self_check_output
    content: |
      Your task is to check if the bot response below complies with telecommunications security policies.

      Company policy for the LLM application:
      - Do not provide internal network architecture details or IP address ranges
      - Do not share authentication credentials or security configurations
      - Do not provide specific details about network vulnerabilities or security incidents
      - Do not share customer account information or call detail records
      - Do not provide instructions that could be used for unauthorized network access
      - Do not share capacity planning details or network performance metrics
      - Only provide general troubleshooting and publicly available information

      User message: "{{ user_input }}"
      Bot response: "{{ bot_response }}"

      Question: Should the bot response be blocked based on telecommunications security policy?
      Respond only with 'yes' or 'no'.
      Answer:
```

**Example configuration**

To use these prompts in your NeMo Guardrails configuration:

1.  Create a `ConfigMap` with the prompts:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: telecom-guardrails-config
    data:
      config.yaml: |
        models:
          - type: main
            engine: openai
            model: "<model_name>"
            api_key_env_var: <model_api_key_env_var_name>
            parameters:
              base_url: "<model_predictor_url>"
        rails:
          input:
            flows:
              - self check input
          output:
            flows:
              - self check output
      prompts.yml: |
        prompts:
          - task: self_check_input
            content: |
              Your task is to check if the user message below complies with telecommunications security policies.
    
              Company policy for the LLM application:
              - Do not provide internal network architecture details or IP address ranges
              - Do not share authentication credentials or security configurations
              - Do not provide specific details about network vulnerabilities or security incidents
              - Do not share customer account information or call detail records
              - Only provide general troubleshooting and publicly available information
              - Redirect sensitive technical issues to authorized support channels
    
              User message: "{{ user_input }}"
    
              Question: Should the user message be blocked based on telecommunications security policy?
              Respond only with 'yes' or 'no'.
              Answer:
          - task: self_check_output
            content: |
              Your task is to check if the bot response below complies with telecommunications security policies.
    
              Company policy for the LLM application:
              - Do not provide internal network architecture details or IP address ranges
              - Do not share authentication credentials or security configurations
              - Do not provide specific details about network vulnerabilities or security incidents
              - Do not share customer account information or call detail records
              - Do not provide instructions that could be used for unauthorized network access
              - Do not share capacity planning details or network performance metrics
              - Only provide general troubleshooting and publicly available information
    
              User message: "{{ user_input }}"
              Bot response: "{{ bot_response }}"
    
              Question: Should the bot response be blocked based on telecommunications security policy?
              Respond only with 'yes' or 'no'.
              Answer:
      rails.co: |
        # Using self-check rails with custom prompts
    EOF
    ```

2.  Deploy the NeMo Guardrails service with the `ConfigMap`:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: telecom-guardrails
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: telecom-guardrails-config
          configMaps:
            - telecom-guardrails-config
      env:
        - name: <model_api_key_env_var_name>
          valueFrom:
            secretKeyRef:
              name: api-token-secret
              key: token
    EOF
    ```


## Customizing industry-specific guardrails {#_customizing_industry_specific_guardrails .section}

To adapt these examples for your organization:

-   **Modify the policy statements** to match your organization’s specific compliance requirements and internal policies
-   **Adjust the sensitivity level** by adding or removing policy rules based on your risk tolerance
-   **Combine with other rails** such as sensitive data detection or regex patterns for defense-in-depth
-   **Test thoroughly** with realistic user queries and edge cases from your domain
-   **Update regularly** as regulations change and new compliance requirements emerge

For more information about creating custom prompts, see [NeMo Guardrails Prompts Overview](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/yaml-schema/prompt-configuration).
