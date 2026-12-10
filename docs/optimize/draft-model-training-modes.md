---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Draft model training modes and resume behavior {#draft-model-training-modes}

Look up what each SDK mode does, which runtime it uses, and how checkpoint resume behaves in Red Hat OpenShift AI before you configure a training job.

## Mode behavior {.section}

The SDK exposes four modes. Each mode determines whether the job trains, how it obtains hidden states, and which runtime it requires. This topic is the reference for mode behavior; the other topics in this section link here instead of repeating the mode definitions.

**Mode behavior and runtime**

| Mode | What the job does | vLLM handling | Runtime |
|---|---|---|---|
| `DATA_ONLY` | Prepares and tokenizes the dataset, extracts verifier hidden states, and saves the inputs. It does not train the draft model. | A managed sidecar, or an external endpoint that you operate | `vllm-extract-cuda` for the sidecar, or `speculator-model-opt-cuda` for an external endpoint |
| `TRAIN_ONLY` | Trains the draft model from saved inputs, using a 90/10 training and validation split, and saves checkpoints after each epoch with the example settings. | None. The job does not run vLLM. | `speculator-model-opt-cuda` |
| `OFFLINE` | Prepares the dataset, extracts hidden states through an external service, and then trains. Training starts automatically after extraction. | An external service that you operate, on the same PVC | `speculator-model-opt-cuda` |
| `ONLINE` | Prepares the dataset and trains while a sidecar generates hidden states on demand. Temporary state files are deleted after use. | A managed sidecar for the duration of the job | `vllm-extract-cuda` |

!!! important
    `DATA_ONLY` does not train a draft model. It only prepares and saves the inputs that a later `TRAIN_ONLY` job consumes.

## Resume behavior by mode {.section}

Set `resume_from_checkpoint=True` in `SpeculatorConfig` to continue a draft-model training run. The trainer finds the latest numbered checkpoint under the job's `output_dir` and continues with the next epoch. It does not select `checkpoint_best`, which identifies the checkpoint with the lowest validation loss.

The setting resumes draft-model training, not preprocessing or hidden-state extraction. What runs again before training depends on the mode.

**Resume behavior by mode**

| Mode | Behavior when resume is enabled |
|---|---|
| `DATA_ONLY` | No effect. This mode has no draft-model training to resume. |
| `TRAIN_ONLY` | Reads the existing processed dataset and indexed hidden states, then restores the training checkpoint. |
| `OFFLINE` | Runs the extraction stage's completion checks first. Completed extraction can be skipped, and an incomplete extraction is restarted. Then restores the training checkpoint. |
| `ONLINE` | Starts the managed sidecar and prepares the dataset again, regenerating responses first if enabled. Then restores training and generates hidden states as samples are needed. |

## Resume defaults {.section}

The SDK default is `resume_from_checkpoint=False`. Enable it explicitly when you continue a run.

The example `TRAIN_ONLY` and `OFFLINE` notebooks set the option to `True`. Check the configuration in the notebook you use before you submit a fresh experiment, because an existing output directory can change how the job starts.

For the resume procedure, see [resume-an-interrupted-draft-model-training-job.md](resume-an-interrupted-draft-model-training-job.md). For a comparison of the training paths, see [choose-a-draft-model-training-path.md](choose-a-draft-model-training-path.md).

## Additional resources

-   [Choose a draft model training path](choose-a-draft-model-training-path.md)
-   [Resume an interrupted draft model training job](resume-an-interrupted-draft-model-training-job.md)
