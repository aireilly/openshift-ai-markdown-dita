---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Train a draft model from saved hidden states {#train-a-draft-model-from-saved-hidden-states}

Run the TRAIN\_ONLY mode to train an EAGLE3 draft model from the processed dataset and hidden states that a DATA\_ONLY job created, without running vLLM again.

## Prerequisites

-   A `DATA_ONLY` job completed and its output is on the shared PVC, as described in [extract-hidden-states-with-a-managed-vllm-sidecar.md](extract-hidden-states-with-a-managed-vllm-sidecar.md) or [extract-hidden-states-with-an-external-vllm-service.md](extract-hidden-states-with-an-external-vllm-service.md).
-   The `speculator-model-opt-cuda` ClusterTrainingRuntime is available.
-   The [TRAIN\_ONLY example notebook][ai-examples-train-only-notebook] is open and connected to the cluster, as described in [open-the-draft-model-training-notebook.md](open-the-draft-model-training-notebook.md).

## About this task

`TRAIN_ONLY` reads the processed text and the saved verifier hidden states from the shared PVC, so the verifier model does not need to process the dataset again. For each batch, the draft model makes predictions, the trainer calculates a loss, and the trainer adjusts the draft-model weights to reduce that error. An epoch is one pass over the training split.

The job loads the saved inputs and initializes the draft model vocabulary mappings, trains and validates on a 90/10 split, and saves a checkpoint after each epoch with the example settings. The verifier model's weights remain unchanged. `TRAIN_ONLY` does not run vLLM or extract new hidden states.

## Procedure

1.  Point to your extraction results.

    Set `PVC_NAME`, `NOTEBOOK_SHARED_PATH`, and `RUN_NAME` to the values for your completed `DATA_ONLY` run. Set `DATA_ONLY_OUTPUT` to the exact PVC URI that you used as `output_dir` in that job.

    ```python
    DATA_ONLY_OUTPUT = "pvc://shared/speculator/run-01"
    ```

    Use the parent directory, not the `hidden_states/` folder and not the workbench path that begins with `/opt/app-root/src/`. For the path rules, see [shared-storage-and-pvc-paths.md](shared-storage-and-pvc-paths.md).

2.  Confirm the training configuration in the configuration cell.

    The notebook stores the configuration in `train_only_trainer`, an instance of `SpeculativeDecodingTrainer`. Update the arguments inside the existing call. Confirm these inputs:

    -   `mode=SpeculatorMode.TRAIN_ONLY` and `speculator_type=SpeculatorType.EAGLE3`.
    -   `verifier_model=VERIFIER_MODEL`: the same verifier model that you used for extraction, as a Hugging Face model ID or a PVC URI.
    -   `data_path=DATA_ONLY_OUTPUT`: the processed dataset directory.
    -   `hidden_states_path=f"{DATA_ONLY_OUTPUT}/hidden_states"`: the indexed hidden-state files.
    -   `config.target_layer_ids=TARGET_LAYER_IDS`: the same four layer IDs that you used for extraction. The example uses `[2, 14, 25, 28]` for Qwen3-0.6B.
3.  Set the training resources and options.

    -   **Resources:** `TRAINING_RESOURCES` requests one GPU, one CPU core, and `32Gi` of system memory. Set `training_resources=TRAINING_RESOURCES` and adjust for your model and cluster.
    -   **Training duration:** `epochs=3` makes three passes over the training split.
    -   **Learning rate:** `lr=1e-4` controls the size of weight updates.
    -   **Sequence length:** `total_seq_len=2048`. Use the same value as the `DATA_ONLY` preprocessing.
    -   **Checkpoint frequency:** `config.checkpoint_freq=1.0` saves after every epoch.

    Confirm `output_dir=TRAIN_ONLY_OUTPUT`. Use PVC URIs for the data, hidden states, and output on the same shared PVC.

    Keep the remaining model and scheduler settings from the example for your first run. For a gated verifier model, pass an authorized token through `env={"HF_TOKEN": HF_TOKEN}`. Do not set `dataset_name` or `regenerate_responses`: `TRAIN_ONLY` reads the already prepared dataset.

    For descriptions of the underlying training options, see the [Speculators training reference][speculators-training]. Configure the job through `SpeculativeDecodingTrainer` in the example notebook. The reference describes CLI arguments; their defaults and handling of missing hidden-state files can differ from this SDK workflow.

4.  Choose a fresh output path, or prepare to resume an earlier run.

    For a fresh experiment, choose an unused `TRAIN_ONLY_OUTPUT` path and a unique `TRAIN_JOB` name, and set `resume_from_checkpoint=False`. Keep `DATA_ONLY_OUTPUT` pointing to the existing extraction results so you can reuse them.

    ```python
    DATA_ONLY_OUTPUT = "pvc://shared/speculator/run-01"
    TRAIN_ONLY_OUTPUT = "pvc://shared/speculator/run-01/checkpoints-trial-02"
    TRAIN_JOB = "eagle3-train-trial-02"
    ```

    To continue an interrupted run, keep the previous checkpoint output path and set `resume_from_checkpoint=True`. For the procedure, see [resume-an-interrupted-draft-model-training-job.md](resume-an-interrupted-draft-model-training-job.md).

5.  Submit the training job with the `speculator-model-opt-cuda` runtime.

    ```python
    trainer_client.train(
        options=[Name(name=TRAIN_JOB)],
        trainer=train_only_trainer,
        runtime="speculator-model-opt-cuda",
    )
    ```

6.  Open the TrainJob in the Red Hat OpenShift AI interface and monitor the training epochs and validation progress in the logs.

    Validation loss measures the draft model's fit on held-out data. A lower value does not establish faster inference. For the metrics that do, see [evaluate-a-trained-draft-model.md](evaluate-a-trained-draft-model.md).

7.  Verify the checkpoints.

    Use the steps in [verify-trained-draft-model-checkpoints.md](verify-trained-draft-model-checkpoints.md) to confirm that the job completed and to identify the checkpoint that validation loss selected. The vocabulary mapping files are created in the processed dataset directory during this job. For their meaning, see [draft-model-vocabulary-mapping-files.md](draft-model-vocabulary-mapping-files.md).

    For additional checkpoint options, see the [Speculators checkpoint arguments reference][speculators-checkpoints].

    The job completes with numbered epoch directories and a `checkpoint_best` link in `TRAIN_ONLY_OUTPUT`.


## Verification

A trained draft model checkpoint exists on the shared PVC, and `checkpoint_best` identifies the checkpoint selected by validation loss.

## Next steps

To compare another training configuration, reuse the same `DATA_ONLY` inputs and save checkpoints to a new training output directory. To measure the trained draft model, see [evaluate-a-trained-draft-model.md](evaluate-a-trained-draft-model.md).

<related-links>
&#10;    <link href="shared-storage-and-pvc-paths.md" format="markdown">&#10;      <linktext>Shared storage and PVC paths for draft model training</linktext>&#10;    </link>&#10;    <link href="draft-model-training-output-artifacts.md" format="markdown">&#10;      <linktext>Draft model training output artifacts</linktext>&#10;    </link>&#10;    <link href="draft-model-vocabulary-mapping-files.md" format="markdown">&#10;      <linktext>Draft model vocabulary mapping files</linktext>&#10;    </link>&#10;    <link href="verify-trained-draft-model-checkpoints.md" format="markdown">&#10;      <linktext>Verify trained draft model checkpoints</linktext>&#10;    </link>&#10;    <link href="resume-an-interrupted-draft-model-training-job.md" format="markdown">&#10;      <linktext>Resume an interrupted draft model training job</linktext>&#10;    </link>&#10;    <link href="evaluate-a-trained-draft-model.md" format="markdown">&#10;      <linktext>Evaluate a trained draft model</linktext>&#10;    </link>&#10;    <link keyref="speculators-offline-training">&#10;      <linktext>Speculators offline training guide</linktext>&#10;    </link>&#10;    <link keyref="speculators-training">&#10;      <linktext>Speculators training reference</linktext>&#10;    </link>&#10;    <link keyref="speculators-checkpoints">&#10;      <linktext>Speculators checkpoint arguments reference</linktext>&#10;    </link>&#10;  
</related-links>
