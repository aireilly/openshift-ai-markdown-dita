---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Improve cache hit accuracy with token-level prefix matching {#enabling-precise-prefix-caching}

You can upgrade from the hash-based `prefix-cache-scorer` to the `precise-prefix-cache-scorer` plugin to improve prefix cache hit accuracy. The precise prefix cache scorer uses token-level matching instead of hash-based detection, resulting in more exact identification of cached prompt prefixes.

## Prerequisites

-   You have cluster administrator privileges or namespace administrator privileges for the namespace where the LLM inference service is deployed.
-   Your deployment has internet access for downloading tokenizer models during EPP pod startup.
-   You have an existing `LLMInferenceService` resource that you want to upgrade to precise prefix caching.

## About this task

!!! important
    The `precise-prefix-cache-scorer` plugin requires a Unix Domain Socket \(UDS\) Tokenizer sidecar that downloads tokenizer models from the internet during EndpointPicker \(EPP\) pod initialization. This scorer is only compatible with connected environments where network access is available. Do not enable precise prefix caching in air-gap \(disconnected\) environments.

## Procedure

1.  Verify that your environment has network access for tokenizer downloads:

    ```terminal
    $ curl -I https://huggingface.co
    ```

    If the command returns HTTP 200 or 301/302 redirect responses, network access is available. If the command times out or fails, your environment does not have the required network access.

2.  Update your `LLMInferenceService` resource to use the `precise-prefix-cache-scorer` plugin.

    For inline configuration:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: <llm_service_name>
      namespace: <namespace>
    spec:
      model:
        uri: hf://<model_uri>
        name: <model_name>
      router:
        scheduler:
          config:
            inline:
              apiVersion: llm-d.ai/v1alpha1
              kind: EndpointPickerConfig
              plugins:
                - type: queue-scorer
                - type: kv-cache-utilization-scorer
                - type: precise-prefix-cache-scorer  # Changed from prefix-cache-scorer
                - type: no-hit-lru-scorer
              schedulingProfiles:
              - name: default
                plugins:
                - pluginRef: queue-scorer
                  weight: 2
                - pluginRef: kv-cache-utilization-scorer
                  weight: 2
                - pluginRef: precise-prefix-cache-scorer  # Changed from prefix-cache-scorer
                  weight: 3
                - pluginRef: no-hit-lru-scorer
                  weight: 2
    ```

3.  Apply the updated configuration:

    ```terminal
    $ oc apply -f <llm_service_yaml>
    ```

4.  Wait for the EPP pod to restart with the new configuration:

    ```terminal
    $ oc get pods -n <namespace> -w | grep epp
    ```

    Wait until the EPP pod reaches the `Running` state with all containers ready. The container count will vary based on your configuration.

5.  Verify that the tokenizer sidecar started successfully:

    ```terminal
    $ oc logs <epp_pod_name> -c tokenizer -n <namespace>
    ```

    Look for log entries indicating successful tokenizer model download and initialization.


## Verification

-   Verify the `precise-prefix-cache-scorer` is active by checking the EPP pod logs:

    ```terminal
    $ oc logs <epp_pod_name> -n <namespace> | grep -i "precise-prefix-cache-scorer"
    ```

    You should see log entries indicating the precise prefix cache scorer plugin was loaded during EPP initialization.


## Troubleshooting {.section .tasktroubleshooting}

If the EPP pod fails to start or the tokenizer sidecar shows download errors:

-   Verify network access is available from the pod:

    ```terminal
    $ oc debug pod/<epp_pod_name> -n <namespace> -- curl -I https://huggingface.co
    ```

-   Check for network policy restrictions that might block egress traffic.
-   If your environment is air-gapped or network access cannot be provided, revert to the hash-based `prefix-cache-scorer` plugin.
