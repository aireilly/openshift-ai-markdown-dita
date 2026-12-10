---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a model with llm-d by selecting a serving configuration {#task-deploy-model-llmd-accelerator}

Use a serving config to set up an `LLMInferenceService`. This example uses CPU and the Endpoint Picker \(EPP\).

## Prerequisites

-   Distributed Inference with llm-d is enabled, and you can create an `LLMInferenceService` in the cluster.
-   The cluster has enough resources for the selected model and its validated configuration.
-   The cluster can access the model source.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

This task describes running a CPU model on a single node with EPP. Adjust the `LLMInferenceService` configuration for your cluster and hardware.

## Procedure

1.  Review the `LLMInferenceServiceConfig` resources that are in the cluster and choose the relevant config for your use case.

    Choose a configuration for your release, model, hardware, and use case, for example:

    ```bash
    $ oc get llminferenceserviceconfig -A
    ```

    The command returns:

    ```bash
    NAMESPACE                 NAME                                                  READY   REASON   AGE
    redhat-ods-applications   v3-6-0-kserve-config-llm-template-cpu                 True             13d
    redhat-ods-applications   v3-6-0-kserve-config-llm-template-ibm-spyre-ppc64le   True             13d
    redhat-ods-applications   v3-6-0-kserve-config-llm-template-ibm-spyre-s390x     True             13d
    ```

    Inspect the CPU config:

    ```bash
    $ oc get llminferenceserviceconfig v3-6-0-kserve-config-llm-template-cpu -n redhat-ods-applications -o yaml
    ```

2.  Add the selected configuration name to the `spec.baseRefs` list in your `LLMInferenceService` resource. If you are updating an existing service, save its resource definition to a file:

    ```bash
    $ oc get llminferenceservice <service_name> -n <namespace> -o yaml > llminferenceservice.yaml
    ```

    Edit the file and add the config name:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: facebook-opt-125m-single
    spec:
      baseRefs:
        - name: v3-6-0-kserve-config-llm-template-cpu
      model:
        uri: hf://facebook/opt-125m
        name: facebook/opt-125m
      replicas: 1
      router:
        scheduler: { }
        route: { }
        gateway: { }
      template:
        containers:
          - name: main
            resources:
              requests:
                cpu: '4'
                memory: 16Gi
              limits:
                cpu: '4'
                memory: 16Gi
    ```

3.  Apply the updated `LLMInferenceService` resource in the cluster:

    ```bash
    $ oc apply -f llminferenceservice.yaml -n <namespace>
    ```

4.  Check the service and its pods for readiness:

    ```bash
    $ oc get llminferenceservice <service_name> -n <namespace>
    ```


## Verification

1.  Confirm that the `LLMInferenceService` and model-serving pod are ready:

    ```bash
    $ oc get pods -n <namespace>
    ```

2.  Send a test inference request to the service's OpenAI-compatible endpoint:

    ```bash
    TOKEN=$(oc whoami -t)
    curl -X POST <endpoint_url>/v1/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $TOKEN" \
      -d '{
        "model": "facebook/opt-125m",
        "prompt": "What is the capital of France?",
        "max_tokens": 50
      }'
    ```

    Replace `<endpoint_url>` with the full endpoint URL for the `LLMInferenceService`. The response should include generated text in the `choices` field.

3.  Confirm that EPP is running and routes requests to the model server. Check that the EPP pod is ready:

    ```bash
    $ oc get pods -n <namespace> | grep router-scheduler
    ```

    In the OpenShift web console, select **Observe** &gt; **Metrics**. Query this promql metric, replacing the namespace placeholder value with the namespace where the inference service is running.

    ```text
    increase(llm_d_epp_scheduler_attempts_total{status="success", namespace="<namespace>"}[5m])
    ```
