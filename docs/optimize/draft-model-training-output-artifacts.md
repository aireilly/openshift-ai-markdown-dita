---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Draft model training output artifacts {#draft-model-training-output-artifacts}

Review the files that draft model training writes to shared storage, including the processed dataset, hidden states, checkpoints, and mode-specific directory layouts.

## Processed dataset files {.section}

Data preparation writes the processed dataset and its metadata to the output directory. These files describe the tokenized conversations and the token statistics that draft model training uses.

**Processed dataset files**

| File | Purpose |
|---|---|
| `data-*.arrow` | Tokenized conversations and metadata that form the processed dataset. |
| `dataset_info.json` | Dataset metadata for the processed Arrow files. |
| `state.json` | State information for the prepared dataset. |
| `token_freq.pt` | Token frequency statistics that training uses to build the draft model vocabulary mappings. |

## Hidden-state files {.section}

Extraction writes indexed `hs_*.safetensors` files under `hidden_states/`. Each indexed file contains the token IDs and verifier model hidden states for one successfully processed sample.

Do not assume that every input sample has a corresponding file when the extraction logs report skipped samples. The number of hidden-state files can be smaller than the number of samples you requested.

You can also see request-named `chatcmpl-*.safetensors` files and `.lock` markers associated with vLLM writes. These are not the indexed sample files that training reads, and a `.lock` marker is not a hidden-state tensor.

## Output layout by mode {.section}

Each mode writes a different layout. Confirm the layout that matches the mode you ran before you look for checkpoints.

**Output directory layout by mode**

| Mode | Layout | Notes |
|---|---|---|
| `DATA_ONLY` | Processed dataset files and `hidden_states/` directly in the output directory. | Inputs only. No checkpoints, because this mode does not train. |
| `TRAIN_ONLY` | Numbered epoch directories and `checkpoint_best` in `TRAIN_ONLY_OUTPUT`. | With the notebook defaults, the first epoch is in `run-01/checkpoints/0/`. |
| `OFFLINE` | Processed dataset, `hidden_states/`, `d2t.npy`, `t2d.npy`, numbered epoch directories, and `checkpoint_best`, all in one output directory. | Does not add a `checkpoints/` subfolder. |
| `ONLINE` | Processed dataset and vocabulary files in a `data/` folder, with numbered epoch directories and `checkpoint_best` at the output root. | Temporary hidden-state files are deleted after use. |

## Checkpoint contents {.section}

Each numbered epoch directory is a checkpoint. A checkpoint contains the draft model weights, the model configuration, and training state.

-   `config.json` contains the draft model configuration.
-   `model.safetensors` contains the draft model weights.
-   Training state includes optimizer and scheduler state when applicable.
-   `val_metrics.json` appears in the checkpoint selected as the best one.

`checkpoint_best` is a link to the saved checkpoint with the lowest validation loss. Epoch directories are numbered from zero, and the best checkpoint is not necessarily the last one. For the verification steps, see [verify-trained-draft-model-checkpoints.md](verify-trained-draft-model-checkpoints.md).

## Conditional files {.section}

Some files appear only when a feature is enabled.

-   `regenerated_responses.jsonl` appears when response regeneration is enabled.
-   `d2t.npy` and `t2d.npy` appear when training creates the vocabulary mappings. They are not created by `DATA_ONLY`. For details, see [draft-model-vocabulary-mapping-files.md](draft-model-vocabulary-mapping-files.md).
-   `interrupted/` can appear after an interruption. The current SDK removes that temporary checkpoint when training resumes.

## Additional resources

-   [Draft model vocabulary mapping files](draft-model-vocabulary-mapping-files.md)
-   [Verify trained draft model checkpoints](verify-trained-draft-model-checkpoints.md)
