---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Evaluate model quality with LLM-as-a-Judge metrics {#using-llm-as-a-judge-metrics-with-lmeval}

You can use a large language model \(LLM\) to assess the quality of outputs from another LLM, known as LLM-as-a-Judge \(LLMaaJ\).

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   Your cluster administrator has installed OpenShift AI and enabled the TrustyAI service for the project where the models are deployed.
-   You are familiar with how to use Unitxt.
-   You have set the following parameters:

    **Parameters**

    <table>
    <thead>
    <tr><th>Parameter</th><th>Description</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Custom template</p></td><td><p>Tells the judge to assign a score between 1 and 10 in a standardized format, based on specific criteria.</p></td></tr>
    <tr><td><p><code>processors.extract_mt_bench_rating_judgment</code></p></td><td><p>Pulls the numerical rating from the judge’s response.</p></td></tr>
    <tr><td><p><code>formats.models.mistral.instruction</code></p></td><td><p>Formats the prompts for the Mistral model.</p></td></tr>
    <tr><td><p>Custom LLM-as-judge metric</p></td><td><p>Uses Mistral-7B with your custom instructions.</p></td></tr>
    </tbody>
    </table>


## About this task

You can use LLMaaJ to:

-   Assess work with no clearly correct answer, such as creative writing.
-   Judge quality characteristics such as helpfulness, safety, and depth.
-   Augment traditional quantitative measures that are used to evaluate a model’s performance \(for example, `ROUGE` metrics\).
-   Test specific quality aspects of your model output.

Follow the custom quality assessment example below to learn more about using your own metrics criteria with LM-Eval to evaluate model responses.

This example uses [Unitxt](https://www.unitxt.ai) to define custom metrics and to see how the model \([flan-t5-small](https://www.huggingface.co/google/flan-t5-small)\) answers questions from MT-Bench, a standard benchmark. Custom evaluation criteria and instructions from the [Mistral-7B](https://www.huggingface.co/mistralai/Mistral-7B-Instruct-v0.2) model are used to rate the answers from 1-10, based on helpfulness, accuracy, and detail.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Apply the following manifest by using the `oc apply -f -` command. The YAML content defines a custom evaluation job \(`LMEvalJob`\), the namespace, and the location of the model you want to evaluate. The YAML contains the following instructions:

    1.  Which model to evaluate.

    2.  What data to use.

    3.  How to format inputs and outputs.

    4.  Which judge model to use.

    5.  How to extract and log results.

        !!! note
            You can also put the YAML manifest into a file using a text editor and then apply it by using the `oc apply -f file.yaml` command.

        ```YAML
        apiVersion: trustyai.opendatahub.io/v1alpha1
        kind: LMEvalJob
        metadata:
         name: custom-eval
         namespace: test
        spec:
         allowOnline: true
         allowCodeExecution: true
         model: hf
         modelArgs:
           - name: pretrained
             value: google/flan-t5-small
        taskList:
         taskRecipes:
             - card:
                 custom: |
                   {
                       "__type__": "task_card",
                       "loader": {
                           "__type__": "load_hf",
                           "path": "OfirArviv/mt_bench_single_score_gpt4_judgement",
                           "split": "train"
                       },
                       "preprocess_steps": [
                           {
                               "__type__": "rename_splits",
                               "mapper": {
                                   "train": "test"
                               }
                           },
                           {
                               "__type__": "filter_by_condition",
                               "values": {
                                   "turn": 1
                               },
                               "condition": "eq"
                           },
                           {
                               "__type__": "filter_by_condition",
                               "values": {
                                   "reference": "[]"
                               },
                               "condition": "eq"
                           },
                           {
                               "__type__": "rename",
                               "field_to_field": {
                                   "model_input": "question",
                                   "score": "rating",
                                   "category": "group",
                                   "model_output": "answer"
                               }
                           },
                           {
                               "__type__": "literal_eval",
                               "field": "question"
                           },
                           {
                               "__type__": "copy",
                               "field": "question/0",
                               "to_field": "question"
                           },
                           {
                               "__type__": "literal_eval",
                               "field": "answer"
                           },
                           {
                               "__type__": "copy",
                               "field": "answer/0",
                               "to_field": "answer"
                           }
                       ],
                       "task": "tasks.response_assessment.rating.single_turn",
                       "templates": [
                           "templates.response_assessment.rating.mt_bench_single_turn"
                       ]
                   }
               template:
                 ref: response_assessment.rating.mt_bench_single_turn
               format: formats.models.mistral.instruction
               metrics:
               - ref: llmaaj_metric
           custom:
             templates:
               - name: response_assessment.rating.mt_bench_single_turn
                 value: |
                   {
                       "__type__": "input_output_template",
                       "instruction": "Please act as an impartial judge and evaluate the quality of the response provided by an AI assistant to the user question displayed below. Your evaluation should consider factors such as the helpfulness, relevance, accuracy, depth, creativity, and level of detail of the response. Begin your evaluation by providing a short explanation. Be as objective as possible. After providing your explanation, you must rate the response on a scale of 1 to 10 by strictly following this format: \"[[rating]]\", for example: \"Rating: [[5]]\".\n\n",
                       "input_format": "[Question]\n{question}\n\n[The Start of Assistant's Answer]\n{answer}\n[The End of Assistant's Answer]",
                       "output_format": "[[{rating}]]",
                       "postprocessors": [
                           "processors.extract_mt_bench_rating_judgment"
                       ]
                   }
             tasks:
               - name: response_assessment.rating.single_turn
                 value: |
                   {
                       "__type__": "task",
                       "input_fields": {
                           "question": "str",
                           "answer": "str"
                       },
                       "outputs": {
                           "rating": "float"
                       },
                       "metrics": [
                           "metrics.spearman"
                       ]
                   }
             metrics:
               - name: llmaaj_metric
                 value: |
                   {
                       "__type__": "llm_as_judge",
                       "inference_model": {
                           "__type__": "hf_pipeline_based_inference_engine",
                           "model_name": "mistralai/Mistral-7B-Instruct-v0.2",
                           "max_new_tokens": 256,
                           "use_fp16": true
                       },
                       "template": "templates.response_assessment.rating.mt_bench_single_turn",
                       "task": "rating.single_turn",
                       "format": "formats.models.mistral.instruction",
                       "main_score": "mistral_7b_instruct_v0_2_huggingface_template_mt_bench_single_turn"
                   }
         logSamples: true
         pod:
           container:
             env:
               - name: HF_TOKEN
                 valueFrom:
                   secretKeyRef:
                     name: hf-token-secret
                     key: token
             resources:
               limits:
                 cpu: '2'
                 memory: 16Gi
        ```


## Verification

A processor extracts the numeric rating from the judge’s natural language response. The final result is available as part of the LMEval Job Custom Resource \(CR\).

!!! note
    The provided scenario example does not work for `s390x`. The scenario works with non-Parquet type dataset task for `s390x`.
