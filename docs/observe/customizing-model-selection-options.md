---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize model selection options for the NVIDIA NIM model serving platform {#Customizing-model-selection-options}

Customize the NVIDIA NIM models shown in the deployment dialog by defining model IDs in a ConfigMap and referencing it from the NIM Account custom resource.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have an NVIDIA Cloud Account \(NCA\) and can access the NVIDIA GPU Cloud \(NGC\) portal.
-   You know the IDs of the NVIDIA NIM models that you want to make available for selection on the NVIDIA NIM model serving platform.

    !!! note
        -   You can find the model ID from the [NGC Catalog](https://catalog.ngc.nvidia.com/). The ID is usually part of the URL path.
        -   You can also find the model ID by using the NGC CLI. For more information, see [NGC CLI reference](https://docs.ngc.nvidia.com/cli/cmd_registry.html#model).

-   You know the name and namespace of your `Account` custom resource \(CR\).

## About this task

The NVIDIA NIM model serving platform provides access to all available NVIDIA NIM models from the NVIDIA GPU Cloud \(NGC\). You can deploy a NIM model by selecting it from the **NVIDIA NIM** list in the **Deploy model** dialog.

## Procedure

1.  In a terminal window, log in to the OpenShift CLI as a cluster administrator as shown in the following example:

    ```console
    oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Define a `ConfigMap` object in a YAML file, similar to the one in the following example, containing the model IDs that you want to make available for selection on the NVIDIA NIM model serving platform:

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
     name: nvidia-nim-enabled-models
    data:
     models: |-
        [
        "mistral-nemo-12b-instruct",
        "llama3-70b-instruct",
        "phind-codellama-34b-v2-instruct",
        "deepseek-r1",
        "qwen-2.5-72b-instruct"
        ]
    ```

3.  Confirm the name and namespace of your `Account` CR:

    ```console
    oc get account -A
    ```

    You see output similar to the following example:

    ```console
    NAMESPACE         NAME       TEMPLATE  CONFIGMAP  SECRET
    redhat-ods-applications  odh-nim-account
    ```

4.  Deploy the `ConfigMap` object in the same namespace as your `Account` CR:

    ```bash
    oc apply -f <configmap-name> -n <namespace>
    ```

    Replace *&lt;configmap-name&gt;* with the name of your YAML file, and *&lt;namespace&gt;* with the namespace of your `Account` CR.

5.  Add the `ConfigMap` object that you previously created to the `spec.modelListConfig` section of your `Account` CR:

    ```console
    oc patch account <account-name> \
      --type='merge' \
      	-p '{"spec": {"modelListConfig": {"name": "<configmap-name>"}}}'
    ```

    Replace *&lt;account-name&gt;* with the name of your `Account` CR, and *&lt;configmap-name&gt;* with your `ConfigMap` object.

6.  Confirm that the `ConfigMap` object is added to your `Account` CR:

    ```console
    oc get account <account-name> -o yaml
    ```

    You see the `ConfigMap` object in the `spec.modelListConfig` section of your `Account` CR, similar to the following output:

    ```yaml
    spec:
     enabledModelsConfig:
     modelListConfig:
      name: <configmap-name>
    ```


## Verification

-   Follow the steps to deploy a model as described in [Deploying models on the NVIDIA NIM model serving platform to deploy a NIM model](../deploy/deploying-models-on-the-nvidia-nim-model-serving-platform.md). You see that the **NVIDIA NIM** list in the **Deploy model** dialog displays your preferred list of models instead of all the models available in the NGC catalog.
