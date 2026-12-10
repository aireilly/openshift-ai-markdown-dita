---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a vLLM/GPU metrics dashboard on a Grafana instance {#deploying-vllm-gpu-metrics-dashboard-grafana}

Deploy Grafana boards to monitor accelerator and vLLM performance metrics.

## Prerequisites

-   You have deployed a Grafana metrics dashboard, as described in [Deploying a Grafana metrics dashboard](deploying-a-grafana-metrics-dashboard.md).
-   You can access a Grafana instance.
-   You have installed `envsubst`, a command-line tool used to substitute environment variables in configuration files. For more information, see the GNU `gettext` documentation.

## Procedure

1.  Define a `GrafanaDashboard` object in a YAML file, similar to the following examples:

    1.  To monitor NVIDIA accelerator metrics, see [`nvidia-vllm-dashboard.yaml`](https://github.com/rh-aiservices-bu/rhoai-uwm/tree/main/rhoai-uwm-grafana/overlays/rhoai-uwm-user-grafana-app/nvidia-vllm-dashboard.yaml).

    2.  To monitor AMD accelerator metrics, see [`amd-vllm-dashboard.yaml`](https://github.com/rh-aiservices-bu/rhoai-uwm/tree/main/rhoai-uwm-grafana/overlays/rhoai-uwm-user-grafana-app/amd-vllm-dashboard.yaml).

    3.  To monitor Intel accelerator metrics, see [`gaudi-vllm-dashboard.yaml`](https://github.com/rh-aiservices-bu/rhoai-uwm/tree/main/rhoai-uwm-grafana/overlays/rhoai-uwm-user-grafana-app/gaudi-vllm-dashboard.yaml).

    4.  To monitor vLLM metrics, see [`grafana-vllm-dashboard.yaml`](https://github.com/rh-aiservices-bu/rhoai-uwm/tree/main/rhoai-uwm-grafana/overlays/rhoai-uwm-user-grafana-app/grafana-vllm-dashboard.yaml).

2.  Create an `inputs.env` file similar to the following example. Replace the `NAMESPACE` and `MODEL_NAME` parameters with your own values:

    ```
    NAMESPACE=<namespace>
    MODEL_NAME=<model-name>
    ```

    Where:

    -   `NAMESPACE`: The target namespace where the model will be deployed.
    -   `MODEL_NAME`: The model name as defined in your InferenceService. The model name is also used to filter the pod name in the Grafana dashboard.
3.  Replace the `NAMESPACE` and `MODEL_NAME` parameters in your YAML file with the values from the `inputs.env` file by performing the following actions:

    1.  Export the parameters described in the `inputs.env` as environment variables:

        ```
        export $(cat inputs.env | xargs)
        ```

    2.  Update the following YAML file, replacing the `${NAMESPACE}` and `${MODEL_NAME}` variables with the values of the exported environment variables, and `dashboard_template.yaml` with the name of the `GrafanaDashboard` object YAML file that you created earlier:

        ```
        envsubst '${NAMESPACE} ${MODEL_NAME}' < dashboard_template.yaml > dashboard_template-replaced.yaml
        ```

4.  Confirm that your YAML file contains updated values.

5.  Deploy the dashboard object:

    ```
    oc create -f dashboard_template-replaced.yaml
    ```


## Verification

You can see the accelerator and vLLM metrics dashboard on your Grafana instance.
