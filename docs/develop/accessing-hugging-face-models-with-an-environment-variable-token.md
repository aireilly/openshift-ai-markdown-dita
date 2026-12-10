---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access Hugging Face models with an environment variable token {#accessing-hugging-face-models-with-an-environment-variable-token}

If the `LMEvalJob` needs to access a model on HuggingFace with the access token, you can set up the `HF_TOKEN` as one of the environment variables for the `lm-eval` container.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   Your cluster administrator has installed OpenShift AI and enabled the TrustyAI service for the project where the models are deployed.

## Procedure

1.  To start an evaluation job for a `huggingface` model, apply the following YAML file to your project through the CLI:

    ```
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: LMEvalJob
    metadata:
      name: evaljob-sample
    spec:
      model: hf
      modelArgs:
      - name: pretrained
        value: huggingfacespace/model
      taskList:
        taskNames:
        - unfair_tos/
      logSamples: true
      pod:
        container:
          env:
          - name: HF_TOKEN
            value: "My HuggingFace token"
    ```

    For example:

    ```
    $ oc apply -f <yaml_file> -n <project_name>
    ```

2.  \(Optional\) You can also create a secret to store the token, then refer the key from the `secretKeyRef` object using the following reference syntax:

    ```
    env:
      - name: HF_TOKEN
        valueFrom:
          secretKeyRef:
            name: my-secret
            key: hf-token
    ```
