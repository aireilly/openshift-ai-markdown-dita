---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify trained draft model checkpoints {#verify-trained-draft-model-checkpoints}

Confirm that a draft model training job completed and identify the checkpoint that validation loss selected so you can test or serve the trained model.

## Prerequisites

-   A `TRAIN_ONLY`, `OFFLINE`, or `ONLINE` job has finished.
-   You can access the job's output directory on the shared PVC from JupyterLab.

## About this task

With the example checkpoint settings, training saves a checkpoint after each epoch and updates `checkpoint_best` when validation loss improves. Epoch directories are numbered from zero, and the best checkpoint is not necessarily the last one.

The directory layout differs by mode. For a `TRAIN_ONLY` run, checkpoints are in `TRAIN_ONLY_OUTPUT`. With the notebook defaults, this path ends in `checkpoints/`. For `OFFLINE` and `ONLINE` runs, the epoch directories are at the output root. For the layouts, see [draft-model-training-output-artifacts.md](draft-model-training-output-artifacts.md).

## Procedure

1.  Confirm that the TrainJob status is **Complete**.

    Open the TrainJob in the Red Hat OpenShift AI interface and review the final logs.

2.  Find the most recent `Updated checkpoint_best -> epoch (loss_epoch=value)` message in the logs.

    This message identifies the checkpoint that validation loss selected.

3.  Open the output directory on the shared PVC.

    Confirm that the numbered epoch directories exist and that `checkpoint_best` points to one of them. For a `TRAIN_ONLY` run with three epochs and the default checkpoint settings, the structure is as follows:

    ```terminal
    <TRAIN_ONLY_OUTPUT>/
    ├── 0/
    ├── 1/
    ├── 2/
    └── checkpoint_best -> <best-epoch>/
    ```

4.  Open `checkpoint_best` and confirm that it contains the expected files.

    -   `config.json`
    -   `model.safetensors`
    -   `val_metrics.json`, in the selected best checkpoint

    The checkpoint also contains training state, including optimizer and scheduler state when applicable. For the meaning of each file, see [draft-model-training-output-artifacts.md](draft-model-training-output-artifacts.md).

    You have identified the checkpoint selected by validation loss and confirmed that it contains a configuration and model weights.


## Verification

The best checkpoint is identified and ready for evaluation or serving.

## Next steps

Validation loss measures the draft model's fit on held-out data. It does not establish that inference is faster. To measure the effect on inference, see [evaluate-a-trained-draft-model.md](evaluate-a-trained-draft-model.md).

## Additional resources

-   [Draft model training output artifacts](draft-model-training-output-artifacts.md)
-   [Draft model vocabulary mapping files](draft-model-vocabulary-mapping-files.md)
-   [Evaluate a trained draft model](evaluate-a-trained-draft-model.md)
