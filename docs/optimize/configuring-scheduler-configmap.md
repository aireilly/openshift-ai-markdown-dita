---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure scheduler using ConfigMap references {#configuring-scheduler-configmap}

You can configure scheduler settings by storing the configuration in a Kubernetes ConfigMap and referencing it from your LLMInferenceService resource. This approach is ideal for sharing configurations across multiple services or managing configurations separately from service definitions.

## Prerequisites

-   You have cluster administrator privileges or namespace administrator privileges for the namespace where you want to deploy the LLM inference service.
-   You have installed OpenShift AI and configured model serving.
-   You have a model that you want to deploy as an LLM inference service, or you have an existing `LLMInferenceService` resource that you want to update.
-   You are familiar with Kubernetes ConfigMaps.

## Procedure

1.  Create a ConfigMap that contains your scheduler configuration. Create a YAML file named `scheduler-config.yaml` with the following content:

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: <llm_scheduler_config>
      namespace: <your_namespace>
    data:
      default-scheduler: |
        apiVersion: llm-d.ai/v1alpha1
        kind: EndpointPickerConfig
        plugins:
          - type: precise-prefix-cache-producer
          - type: prefix-cache-scorer
            parameters:
              prefixMatchInfoProducerName: precise-prefix-cache-producer
          - type: queue-scorer
        schedulingProfiles:
          - name: default
            plugins:
              - pluginRef: precise-prefix-cache-producer
                weight: 2
              - pluginRef: prefix-cache-scorer
                weight: 2
              - pluginRef: queue-scorer
                weight: 3
    ```

    where:

    -   `data`: This section contains a key,`default-scheduler`, with the scheduler configuration as its value.
    -   `data.default-scheduler`: The scheduler configuration. You can include multiple configurations by adding more keys to the `data` section.
2.  Apply the ConfigMap to your cluster:

    ```terminal
    $ oc apply -f scheduler-config.yaml
    ```

3.  Verify that the ConfigMap was created successfully:

    ```terminal
    $ oc get configmap llm-scheduler-config -n <your_namespace>
    ```

4.  Create or edit your `LLMInferenceService` resource to reference the ConfigMap. For example, create a YAML file named `llm-service.yaml`:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: <llm_service_with_configmap>
      namespace: <your_namespace>
    spec:
      model:
        uri: hf://<your_model_uri>
        name: <your_model_name>
      router:
        scheduler:
          config:
            ref:
              name: <llm_scheduler_config>
              key: <default_scheduler>
    ```

    where:

    -   `ref.name`: Specifies the ConfigMap name
    -   `ref.key`: Specifies which key within the ConfigMap contains the scheduler configuration.
5.  Apply the LLMInferenceService configuration:

    ```terminal
    $ oc apply -f llm-service.yaml
    ```

6.  Verify that the LLM inference service is running with the scheduler configuration from the ConfigMap:

    ```terminal
    $ oc get llminferenceservice llm-service-with-configmap -n <your_namespace>
    ```

    Wait until the service reaches the `Ready` state.


## Verification

-   Send test requests to your LLM inference service to verify that it handles requests correctly with the configured scheduler settings.
