---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Resume an interrupted draft model training job {#resume-an-interrupted-draft-model-training-job}

Restart an interrupted TRAIN\_ONLY, OFFLINE, or ONLINE job from the latest numbered checkpoint so that you do not repeat completed training epochs.

## Prerequisites

-   A previous `TRAIN_ONLY`, `OFFLINE`, or `ONLINE` job stopped before it finished.
-   The job's checkpoints remain on the shared PVC.
-   The same verifier model, prepared inputs, target layer IDs, and draft-model settings are available.
-   For `OFFLINE`, the external vLLM service is running. For `ONLINE`, resources are available for the job to start its managed vLLM sidecar.

## About this task

If a training job stops before it finishes, you can continue from a saved checkpoint instead of repeating all training from the beginning. Set `resume_from_checkpoint=True` in `SpeculatorConfig` to restore the draft-model weights, optimizer state, and scheduler state when available. The trainer finds the latest numbered checkpoint under the job's `output_dir` and continues with the next epoch. It does not select `checkpoint_best`, which identifies the checkpoint with the lowest validation loss.

With the example's checkpoint settings, progress is saved after each training epoch. Work performed after the last saved checkpoint must run again. If no numbered checkpoint exists, training starts from epoch 0.

!!! important
    Resume has no effect in `DATA_ONLY`. That mode has no draft-model training to restore.

For the behavior of each mode during resume, see [draft-model-training-modes.md](draft-model-training-modes.md).

## Procedure

1.  Review the stopped job's logs and output directory to identify its last saved numbered checkpoint.

    An interruption can produce an `interrupted/` directory. The current SDK removes that temporary checkpoint when it resumes and uses the latest numbered checkpoint instead.

2.  Open the notebook for the interrupted training path and keep the same output directory.

    -   **`TRAIN_ONLY`:** Keep `TRAIN_ONLY_OUTPUT`, `DATA_ONLY_OUTPUT`, and the indexed hidden-state path from the original run.
    -   **`OFFLINE`:** Keep `OFFLINE_OUTPUT` and the original model, dataset, and extraction paths.
    -   **`ONLINE`:** Keep `ONLINE_OUTPUT` and the original model and dataset settings.

    For example, to resume a `TRAIN_ONLY` run whose checkpoints are in `pvc://shared/speculator/run-01/checkpoints`, retain the parent directory:

    ```python
    TRAIN_ONLY_OUTPUT = "pvc://shared/speculator/run-01/checkpoints"
    ```

    Use the parent directory that contains the numbered epoch folders, not a specific epoch folder and not `checkpoint_best`.

3.  Set `resume_from_checkpoint=True` inside the existing `SpeculatorConfig(...)` call.

    Update the cell that defines `train_only_trainer`, `offline_trainer`, or `online_trainer`. Keep the other settings in that call, including `target_layer_ids`.

    ```python
    config=SpeculatorConfig(
        target_layer_ids=TARGET_LAYER_IDS,
        resume_from_checkpoint=True,
        # Keep your other configuration settings here.
    ),
    ```

4.  Keep `epochs` set to the intended total for the run.

    Set `epochs` to the total number of epochs for the run, not the number of additional epochs. For example, with `epochs=3` and checkpoint `0/` saved, the trainer starts at epoch index `1` and runs the remaining two epochs.

5.  Change the TrainJob name and keep `RUN_NAME` and the output path unchanged.

    In the trainer configuration cell, change the assignment for `TRAIN_JOB`, `OFFLINE_JOB`, or `ONLINE_JOB` to a new TrainJob name. Run that cell again so that the notebook still points to the original checkpoints.

6.  Submit the job with the same runtime as the original job.

    Use `speculator-model-opt-cuda` for `TRAIN_ONLY` and `OFFLINE`, and `vllm-extract-cuda` for `ONLINE`.

7.  Verify that training resumed.

    1.  Open the new TrainJob's logs and look for `Found checkpoint at ...` and `Resuming training on ... epoch.`

        Confirm that the checkpoint path matches the original run and that training continues at the expected epoch. The resume message uses zero-based epoch numbering.

    2.  Confirm that training and validation progress continue.

    3.  After the job finishes, confirm that its status is **Complete** and inspect the updated checkpoints on the shared PVC.

        For the checkpoint checks, see [verify-trained-draft-model-checkpoints.md](verify-trained-draft-model-checkpoints.md).


    The logs show the saved checkpoint and the resumed epoch, and the job completes.


## Verification

The interrupted run continues from the latest numbered checkpoint and writes new checkpoints to the original output directory.

## Next steps

To start a separate experiment instead, use a new output directory and set `resume_from_checkpoint=False`.

!!! warning
    Setting `resume_from_checkpoint=False` against an existing checkpoint directory starts from epoch 0 and can overwrite its checkpoints.

## Additional resources

-   [Draft model training modes and resume behavior](draft-model-training-modes.md)
-   [Draft model training output artifacts](draft-model-training-output-artifacts.md)
-   [Verify trained draft model checkpoints](verify-trained-draft-model-checkpoints.md)
