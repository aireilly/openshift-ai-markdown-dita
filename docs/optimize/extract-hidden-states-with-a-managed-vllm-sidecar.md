---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Extract hidden states with a managed vLLM sidecar {#extract-hidden-states-with-a-managed-vllm-sidecar}

Run the DATA\_ONLY mode with the SDK-managed vLLM sidecar to prepare a dataset and save verifier hidden states for later training in Red Hat OpenShift AI.

## Prerequisites

-   You confirmed the prerequisites in [draft-model-training-prerequisites.md](draft-model-training-prerequisites.md).
-   You created a workbench with shared storage, as described in [create-a-workbench-with-shared-storage.md](create-a-workbench-with-shared-storage.md).
-   The `DATA_ONLY` notebook is open and connected to the cluster, as described in [open-the-draft-model-training-notebook.md](open-the-draft-model-training-notebook.md).
-   The `vllm-extract-cuda` ClusterTrainingRuntime is available.
-   Your verifier model fits on one GPU, because the managed sidecar currently supports one GPU.

## About this task

A draft model learns from dataset text and from the verifier model's hidden states, which are the internal representations that the verifier produces when it processes that text. `DATA_ONLY` collects and saves these training inputs before you train the draft model.

The job prepares the dataset, extracts hidden states from the configured verifier layers, and saves the inputs to shared storage. `DATA_ONLY` does not train the draft model or change the verifier model's weights.

With this option, the SDK starts vLLM in the extraction job pod. Use it for a first run when your verifier model fits on one GPU.

## Procedure

1.  Open the [DATA\_ONLY example notebook][ai-examples-data-only-notebook] and run the setup and cluster-connection cells.

    The example uses the `Qwen/Qwen3-0.6B` verifier model. Keep its package versions, including `speculators==0.6.0` and `torchvision==0.24.0`, in `packages_to_install`.

2.  Set the storage and run name.

    Update `PVC_NAME` and `NOTEBOOK_SHARED_PATH` for your workbench. Choose a new `RUN_NAME` so that `DATA_ONLY_OUTPUT` points to a fresh output directory.

    For the path rules, see [shared-storage-and-pvc-paths.md](shared-storage-and-pvc-paths.md).

3.  Set `dataset_name` and `regenerate_responses` in the trainer configuration cell.

    `dataset_name` selects the input dataset. Set `regenerate_responses=False` to use its existing assistant responses, or `True` to generate new responses with the verifier model. For the supported datasets and the effect of each setting, see [select-a-training-dataset.md](select-a-training-dataset.md).

4.  Configure the verifier model and the sidecar resources.

    -   Set `verifier_model` to a Hugging Face model ID or a `pvc://claim/path` URI.
    -   Leave `vllm_endpoint` unset.
    -   Set `vllm_resources` with `"nvidia.com/gpu": 1`, plus CPU and memory suitable for the verifier model.
    -   For a verifier model on a PVC, supply its four layer IDs in `SpeculatorConfig(target_layer_ids=[...])`. For a Hugging Face model ID, the SDK can detect the IDs. The example explicitly sets `[2, 14, 25, 28]` for Qwen3-0.6B.

    Set `output_dir=DATA_ONLY_OUTPUT` using a PVC URI. For a gated verifier model, pass an authorized token through `env={"HF_TOKEN": HF_TOKEN}`. Keep `mode=SpeculatorMode.DATA_ONLY` and the draft-model architecture setting that the notebook provides.

5.  Submit the extraction job with the `vllm-extract-cuda` runtime.

    ```python
    trainer_client.train(
        options=[Name(name=DATA_JOB)],
        trainer=data_only_sidecar,
        runtime="vllm-extract-cuda",
    )
    ```

    Submit only this option. You do not need to run both extraction methods in the notebook.

6.  Open the TrainJob in the Red Hat OpenShift AI interface and monitor its status and extraction progress in the logs.

    With the managed option, extraction waits for vLLM to become ready before it processes samples.

7.  Confirm that the job completed and that the saved inputs are present.

    1.  Confirm that the TrainJob status is **Complete**.

        Check the final logs for `Data extraction complete. Hidden states saved to` followed by the hidden-state directory. Review the logs for skipped samples or extraction errors.

    2.  Open the output directory on the shared PVC in JupyterLab.

        With the example values `PVC_NAME="shared"` and `RUN_NAME="run-01"`, the workbench path is `/opt/app-root/src/shared/speculator/run-01/`. Adjust this path to your workbench mount and run name.

        ```terminal
        <output_dir>/
        ├── data-*.arrow
        ├── dataset_info.json
        ├── state.json
        ├── token_freq.pt
        └── hidden_states/
            ├── hs_0.safetensors
            ├── hs_1.safetensors
            └── ...
        ```

    3.  Confirm that the directory contains the processed dataset, `token_freq.pt`, and indexed `hs_*.safetensors` files under `hidden_states/`.

        If response regeneration is enabled, the output also includes `regenerated_responses.jsonl`. For the meaning of each file, see [draft-model-training-output-artifacts.md](draft-model-training-output-artifacts.md).


    The output directory contains the processed dataset and indexed hidden-state files, and the final log line names the hidden-state directory.


## Verification

`DATA_ONLY` saved the processed dataset and hidden states on the shared PVC. The draft model is not trained yet.

## Next steps

Continue with [train-a-draft-model-from-saved-hidden-states.md](train-a-draft-model-from-saved-hidden-states.md). Set its `data_path` to this output directory and its `hidden_states_path` to the `hidden_states/` subdirectory, using PVC URIs. The vocabulary mapping files are created during training, not during this job.

<related-links>
&#10;    <link href="select-a-training-dataset.md" format="markdown">&#10;      <linktext>Select a training dataset and responses</linktext>&#10;    </link>&#10;    <link href="draft-model-training-output-artifacts.md" format="markdown">&#10;      <linktext>Draft model training output artifacts</linktext>&#10;    </link>&#10;    <link href="verify-trained-draft-model-checkpoints.md" format="markdown">&#10;      <linktext>Verify trained draft model checkpoints</linktext>&#10;    </link>&#10;    <link href="train-a-draft-model-from-saved-hidden-states.md" format="markdown">&#10;      <linktext>Train a draft model from saved hidden states</linktext>&#10;    </link>&#10;    <link keyref="speculators-offline-training">&#10;      <linktext>Speculators offline training guide</linktext>&#10;    </link>&#10;  
</related-links>
