---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Open the draft model training notebook {#open-the-draft-model-training-notebook}

Clone the AI Examples repository and open the notebook for the training path you selected so you can configure and submit draft model training jobs.

## Prerequisites

-   A workbench is running with JupyterLab and shared storage attached, as described in [create-a-workbench-with-shared-storage.md](create-a-workbench-with-shared-storage.md).
-   You have your OpenShift API server URL and token, which you can obtain from the OpenShift web console's **Copy login command** page.

## About this task

The example notebooks install the Kubeflow SDK, connect to the cluster, and check the training runtime for the selected mode. They accompany the supported training workflow described in this documentation. Treat the notebooks as examples and adapt them to your environment.

Follow the notebook's installation instructions for the Kubeflow SDK. Use the training runtime images supplied with your Red Hat OpenShift AI release, and do not upgrade their packages separately.

## Procedure

1.  Open a JupyterLab terminal.

2.  Clone the AI Examples repository.

    ```terminal
    $ git clone https://github.com/red-hat-data-services/red-hat-ai-examples.git
    ```

3.  In the file browser, go to `red-hat-ai-examples/examples/fine-tuning/rhoai-3.6/speculator/`.

4.  Open the notebook for the training path that you selected.

    -   `data-only/` for `DATA_ONLY`.
    -   `train-only/` for `TRAIN_ONLY`.
    -   `offline/` for `OFFLINE`.
    -   `online/` for `ONLINE`.

    For help selecting a path, see [choose-a-draft-model-training-path.md](choose-a-draft-model-training-path.md).

5.  Run the setup and cluster-connection cells.

    The notebook connects to the cluster and checks the training runtime that the selected mode uses.


## Verification

The notebook for your selected training path is open in JupyterLab and connected to the cluster.

## Next steps

Configure and submit the job:

-   For `DATA_ONLY` with a managed sidecar, see [extract-hidden-states-with-a-managed-vllm-sidecar.md](extract-hidden-states-with-a-managed-vllm-sidecar.md).
-   For `DATA_ONLY` with an external service, see [extract-hidden-states-with-an-external-vllm-service.md](extract-hidden-states-with-an-external-vllm-service.md).
-   For `TRAIN_ONLY`, see [train-a-draft-model-from-saved-hidden-states.md](train-a-draft-model-from-saved-hidden-states.md).
-   For `OFFLINE`, see [extract-hidden-states-and-train-in-one-offline-job.md](extract-hidden-states-and-train-in-one-offline-job.dita).
-   For `ONLINE`, see [train-a-draft-model-with-on-demand-hidden-states.md](train-a-draft-model-with-on-demand-hidden-states.dita).

For the `DATA_ONLY` then `TRAIN_ONLY` path, complete the `DATA_ONLY` notebook before you open the `TRAIN_ONLY` notebook.

## Additional resources

-   [Extract hidden states with a managed vLLM sidecar](extract-hidden-states-with-a-managed-vllm-sidecar.md)
-   [Train a draft model from saved hidden states](train-a-draft-model-from-saved-hidden-states.md)
-   [Extract hidden states and train in one offline job](extract-hidden-states-and-train-in-one-offline-job.dita)
-   [Train a draft model with on-demand hidden states](train-a-draft-model-with-on-demand-hidden-states.dita)
