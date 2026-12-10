---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize the graceful shutdown timeout for Distributed Inference with llm-d deployments {#llmd-customizing-graceful-shutdown-timeout}

You can customize the graceful shutdown timeout for your Distributed Inference with llm-d deployment to give in-flight requests enough time to complete before a pod terminates. Larger models or workloads with long output sequences might require a longer drain window than the default to avoid dropping active requests during rolling updates or scale-down events.

## Prerequisites

-   A running Distributed Inference with llm-d deployment with an `LLMInferenceService` resource.
-   You have logged in as a user with `cluster-admin` privileges.
-   You know the maximum output token length and the observed time per output token \(TPOT\) for your deployed model.

## About this task

By adjusting the `terminationGracePeriodSeconds` value in the `LLMInferenceService` resource, you control how long Kubernetes waits before forcefully terminating a pod. KServe automatically computes the vLLM `--shutdown-timeout` from this value, so you do not need to set it manually.

## Procedure

1.  Calculate the required `terminationGracePeriodSeconds` value for your model.

    Use the following formula:

    ```text
    terminationGracePeriodSeconds = preStop + drain_time + buffer
    ```

    where:

    `preStop`
    :   Specifies the duration of the Kubernetes `preStop` hook, which defaults to 15 seconds. During this period, Kubernetes removes the pod from the Service endpoints so that the scheduler no longer routes new requests to it.

    `drain_time`
    :   Specifies the minimum time required for in-flight requests to finish. Calculate this as `max_output_tokens x time_per_output_token`.

    `buffer`
    :   Specifies a small safety margin to account for processing delays. A value of 5 seconds is typically enough.

    For example, consider a model with a maximum output length of 2048 tokens and a measured TPOT of 15 ms:

    ```text
    drain_time = 2048 x 0.015s = 30.7s, approximately 31s
    terminationGracePeriodSeconds = 15 + 31 + 5 = 51s
    ```

    Round up to a value such as 55 or 60 seconds for additional margin.

    !!! note
        The appropriate value depends on your specific model size and workload characteristics. Models with longer output sequences or slower per-token generation times require higher values.

2.  Edit the `LLMInferenceService` resource to set the `terminationGracePeriodSeconds` value:

    ```terminal
    $ oc edit llminferenceservice <LLMISVC_NAME> -n <NAMESPACE>
    ```

    Add the `terminationGracePeriodSeconds` field under the appropriate spec path for your workload type:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: <LLMISVC_NAME>
      namespace: <NAMESPACE>
    spec:
      template:
        terminationGracePeriodSeconds: 60
      model:
        uri: hf://<MODEL_URI>
        name: <MODEL_NAME>
    ```

    The `spec.template.terminationGracePeriodSeconds` path sets the grace period for decoder pods. For prefill pods, use `.spec.prefill.template.terminationGracePeriodSeconds`. For worker pods, use `.spec.worker.terminationGracePeriodSeconds`.

    where:

    `<LLMISVC_NAME>`
    :   Specifies the name of the `LLMInferenceService` resource.

    `<NAMESPACE>`
    :   Specifies the namespace that contains the `LLMInferenceService`.

    `<MODEL_URI>`
    :   Specifies the Hugging Face model URI.

    `<MODEL_NAME>`
    :   Specifies the model name.

3.  Skip the `--shutdown-timeout` flag. KServe computes this value automatically from the `terminationGracePeriodSeconds` that you set.

    For example, with the default `terminationGracePeriodSeconds` of 60 seconds and a `preStop` hook of 15 seconds, KServe computes a `--shutdown-timeout` of about 40 seconds. When you increase `terminationGracePeriodSeconds`, the computed `--shutdown-timeout` increases proportionally.


## Verification

1.  Verify that the pod spec reflects the updated `terminationGracePeriodSeconds` value:

    ```terminal
    $ oc get pod -l app.kubernetes.io/name=<LLMISVC_NAME>,app.kubernetes.io/part-of=llminferenceservice -n <NAMESPACE> -o jsonpath='{.items[*].spec.terminationGracePeriodSeconds}'
    ```

    The output shows the value that you set in the `LLMInferenceService` resource.

2.  Verify that the vLLM container arguments include the computed `--shutdown-timeout` value:

    ```terminal
    $ oc get pod -l app.kubernetes.io/name=<LLMISVC_NAME>,app.kubernetes.io/part-of=llminferenceservice -n <NAMESPACE> -o jsonpath='{.items[].spec.containers[0].args}' | grep -o 'shutdown-timeout[^,]'
    ```

    The `--shutdown-timeout` value reflects the adjusted grace period minus the `preStop` duration and internal processing time.
