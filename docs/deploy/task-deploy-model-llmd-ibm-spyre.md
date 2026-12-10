---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a model with llm-d on IBM Spyre AI accelerators {#task-deploy-model-llmd-ibm-spyre}

Use an IBM Z or IBM Power serving config to set up an `LLMInferenceService`.

## Prerequisites

-   Distributed Inference with llm-d is enabled, and you can create an `LLMInferenceService` in the cluster.
-   The cluster has IBM Power \(`ppc64le`\) or IBM Z \(`s390x`\) nodes with IBM Spyre AI accelerators, and the device plugin or Operator for Spyre advertises `ibm.com/spyre_pf` or `ibm.com/spyre_vf` on those nodes.
-   The model is verified for vLLM Spyre on that node architecture.
-   The cluster can access the model source.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

Select the IBM Spyre `LLMInferenceServiceConfig` for your cluster architecture, name it in your `LLMInferenceService`, and request the IBM Spyre devices that the model needs.

Red Hat OpenShift AI provides one IBM Spyre configuration for each node architecture.

| Node architecture | Configuration name | Extended resource to request |
|---|---|---|
| IBM Power \(`ppc64le`\) | `v3-6-0-kserve-config-llm-template-ibm-spyre-ppc64le` | `ibm.com/spyre_pf` |
| IBM Z \(`s390x`\) | `v3-6-0-kserve-config-llm-template-ibm-spyre-s390x` | `ibm.com/spyre_vf` |

Each configuration supplies the vLLM Spyre runtime image and the Spyre environment variables for its architecture. The IBM Spyre configurations serve a model on a single node.

The example in this procedure serves a Granite model on one Spyre device on IBM Power with the Endpoint Picker \(EPP\).

## Procedure

1.  List the accelerator configurations that the cluster provides:

    ```bash
    $ oc get llminferenceserviceconfig -A
    ```

    The command returns one configuration for each supported AI accelerator, including IBM Spyre configurations:

    ```bash
    NAMESPACE                 NAME                                                  READY   REASON   AGE
    redhat-ods-applications   v3-6-0-kserve-config-llm-template-ibm-spyre-ppc64le   True             13d
    redhat-ods-applications   v3-6-0-kserve-config-llm-template-ibm-spyre-s390x     True             13d
    # ...
    ```

2.  Confirm the extended resource and the topology that the configuration expects:

    ```bash
    $ oc get llminferenceserviceconfig -n redhat-ods-applications \
      -l opendatahub.io/config-type=accelerator \
      -o custom-columns='NAME:.metadata.name,ACCELERATOR:.metadata.annotations.opendatahub\.io/recommended-accelerators,TOPOLOGY:.metadata.annotations.opendatahub\.io/supported-topologies,SUPPORT:.metadata.annotations.opendatahub\.io/support-status'
    ```

    The IBM Spyre rows name the device resource for each architecture:

    ```bash
    NAME                                                  ACCELERATOR            TOPOLOGY                   SUPPORT
    v3-6-0-kserve-config-llm-template-ibm-spyre-ppc64le   ["ibm.com/spyre_pf"]   ["workload-single-node"]   <none>
    v3-6-0-kserve-config-llm-template-ibm-spyre-s390x     ["ibm.com/spyre_vf"]   ["workload-single-node"]   <none>
    ```

    To see the image, the environment variables, and the volumes that a configuration supplies, inspect it in full:

    ```bash
    $ oc get llminferenceserviceconfig <config_name> -n redhat-ods-applications -o yaml
    ```

3.  Confirm that the cluster has nodes with Spyre devices and that the devices are not already allocated:

    ```bash
    $ oc get nodes -o custom-columns='NAME:.metadata.name,ARCH:.status.nodeInfo.architecture,SPYRE_PF:.status.capacity.ibm\.com/spyre_pf,SPYRE_VF:.status.capacity.ibm\.com/spyre_vf'
    ```

    A listed configuration describes serving settings only. It does not show which nodes have Spyre hardware or whether they have enough capacity for the model.

4.  Add the configuration name to the `spec.baseRefs` list in your `LLMInferenceService` resource, and request the Spyre devices in the `main` container. If you are updating an existing service, save its resource definition to a file:

    ```bash
    $ oc get llminferenceservice <service_name> -n <namespace> -o yaml > llminferenceservice.yaml
    ```

    Edit the file and add the configuration name for your architecture. The following example serves a Granite model on IBM Power with one Spyre physical function:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: granite-33-8b-instruct-spyre
    spec:
      baseRefs:
        - name: v3-6-0-kserve-config-llm-template-ibm-spyre-ppc64le
      model:
        uri: hf://ibm-granite/granite-3.3-8b-instruct
        name: ibm-granite/granite-3.3-8b-instruct
      replicas: 1
      router:
        scheduler: { }
        route: { }
        gateway: { }
      template:
        containers:
          - name: main
            env:
              - name: VLLM_ADDITIONAL_ARGS
                value: --max-model-len 3072 --max-num-seqs 16
            resources:
              requests:
                cpu: '4'
                memory: 16Gi
                ibm.com/spyre_pf: '1'
              limits:
                cpu: '4'
                memory: 16Gi
                ibm.com/spyre_pf: '1'
    ```

    Request the same device count in the `requests` and `limits` fields.

    To serve the model on IBM Z, replace the configuration name with `v3-6-0-kserve-config-llm-template-ibm-spyre-s390x` and the resource name with `ibm.com/spyre_vf`.

5.  Apply the updated `LLMInferenceService` resource in the cluster:

    ```bash
    $ oc apply -f llminferenceservice.yaml -n <namespace>
    ```

6.  Check the service and its pods for readiness:

    ```bash
    $ oc get llminferenceservice <service_name> -n <namespace>
    ```

    The model server compiles the model for the Spyre devices on first start, so the pod can take several minutes to become ready.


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
        "model": "ibm-granite/granite-3.3-8b-instruct",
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
