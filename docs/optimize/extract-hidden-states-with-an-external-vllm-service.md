---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Extract hidden states with an external vLLM service {#extract-hidden-states-with-an-external-vllm-service}

Run the DATA\_ONLY mode against an existing vLLM service that is configured for hidden-state extraction, then reuse the saved inputs in a later training job.

## Prerequisites

-   You confirmed the prerequisites in [draft-model-training-prerequisites.md](draft-model-training-prerequisites.md).
-   You created a workbench with shared storage and opened the notebook, as described in [create-a-workbench-with-shared-storage.md](create-a-workbench-with-shared-storage.md) and [open-the-draft-model-training-notebook.md](open-the-draft-model-training-notebook.md).
-   A vLLM service configured for hidden-state extraction runs in the same project as the job and mounts the same PVC.
-   The `speculator-model-opt-cuda` ClusterTrainingRuntime is available.

## About this task

Choose this option when you already operate an extraction-ready vLLM service. It also supports a multi-GPU verifier model when the service is configured for parallelism.

With an external endpoint, the service and the extraction job must use the same PVC in the same project. The service writes hidden-state files to the directory that you configure. `DATA_ONLY` still does not train the draft model.

!!! note
    For a deployment template for the external service, see the [AI Examples external vLLM guide][ai-examples-external-vllm]. That template is an example and is not an officially supported deployment procedure.

## Procedure

1.  Open the [DATA\_ONLY example notebook][ai-examples-data-only-notebook] and run the setup and cluster-connection cells.

2.  Set the storage and run name.

    Update `PVC_NAME` and `NOTEBOOK_SHARED_PATH` for your workbench. Choose a new `RUN_NAME` so that `DATA_ONLY_OUTPUT` points to a fresh output directory. If you already ran the managed option, use a different run name and output directory to keep the first run's results.

3.  Set `dataset_name` and `regenerate_responses` in the trainer configuration cell.

    For the supported datasets and the effect of each setting, see [select-a-training-dataset.md](select-a-training-dataset.md).

4.  Configure the external endpoint.

    -   Set `verifier_model` to a PVC URI for the same verifier model that the service serves.
    -   Set `vllm_endpoint` to the service URL, including `/v1`.
    -   Do not set `vllm_resources`. Configure resources on the service's deployment instead.
    -   Set `hidden_states_path` to the hidden-state directory on the shared PVC. The example uses `f"{DATA_ONLY_OUTPUT}/hidden_states"`. Match the directory that the service is configured to write to.
    -   Supply the four `target_layer_ids` that match the verifier model and the extraction configuration of the service. Do not reuse the Qwen3-0.6B layer IDs for a different verifier model.

    Set `output_dir=DATA_ONLY_OUTPUT`, using a PVC URI. For a gated verifier model, pass an authorized token through `env={"HF_TOKEN": HF_TOKEN}`. Keep `mode=SpeculatorMode.DATA_ONLY` and the draft-model architecture setting that the notebook provides.

5.  Submit the extraction job with the `speculator-model-opt-cuda` runtime.

    ```python
    trainer_client.train(
        options=[Name(name=DATA_EXT_JOB)],
        trainer=data_only_external,
        runtime="speculator-model-opt-cuda",
    )
    ```

6.  Open the TrainJob in the Red Hat OpenShift AI interface and monitor its status and extraction progress in the logs.

    Check that the logs show the configured vLLM endpoint and that extraction is progressing.

7.  Confirm that the job completed and that the saved inputs are present.

    1.  Confirm that the TrainJob status is **Complete** and look for `Data extraction complete. Hidden states saved to` in the final logs.

    2.  Open the output directory on the shared PVC and confirm the processed dataset, `token_freq.pt`, and indexed `hs_*.safetensors` files under `hidden_states/`.

        For the meaning of each file, see [draft-model-training-output-artifacts.md](draft-model-training-output-artifacts.md).


    The completion message names the hidden-state directory, and the output matches the `DATA_ONLY` layout.


## Verification

The external vLLM service wrote hidden states to the shared PVC, and the job saved the processed dataset. The draft model is not trained yet.

## Next steps

Continue with [train-a-draft-model-from-saved-hidden-states.md](train-a-draft-model-from-saved-hidden-states.md) to train from these saved inputs.

This task differs from [extract-hidden-states-and-train-in-one-offline-job.md](extract-hidden-states-and-train-in-one-offline-job.dita) only in that it saves inputs for a later `TRAIN_ONLY` job instead of training in the same job.

<related-links>
&#10;    <link href="select-a-training-dataset.md" format="markdown">&#10;      <linktext>Select a training dataset and responses</linktext>&#10;    </link>&#10;    <link href="draft-model-training-output-artifacts.md" format="markdown">&#10;      <linktext>Draft model training output artifacts</linktext>&#10;    </link>&#10;    <link href="verify-trained-draft-model-checkpoints.md" format="markdown">&#10;      <linktext>Verify trained draft model checkpoints</linktext>&#10;    </link>&#10;    <link href="train-a-draft-model-from-saved-hidden-states.md" format="markdown">&#10;      <linktext>Train a draft model from saved hidden states</linktext>&#10;    </link>&#10;    <link keyref="ai-examples-external-vllm">&#10;      <linktext>AI Examples external vLLM guide</linktext>&#10;    </link>&#10;  
</related-links>
