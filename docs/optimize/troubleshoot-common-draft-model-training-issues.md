---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot common draft model training issues {#troubleshoot-common-draft-model-training-issues}

Identify the draft model training symptoms that the product documentation describes, and apply the documented recovery for each in Red Hat OpenShift AI.

## Symptoms and documented recovery {.section}

The symptoms in this topic are the ones that the draft model training documentation explicitly describes. Apply only the recovery that the corresponding mode documentation states.

**Draft model training symptoms and recovery**

| Symptom | Where it appears | Documented recovery |
|---|---|---|
| Fewer hidden-state files than input samples | `DATA_ONLY` and `OFFLINE` extraction | The extraction logs report skipped samples. Confirm the skipped-sample messages, and do not assume that every input sample has a corresponding file. |
| Unexpected `chatcmpl-*.safetensors` or `.lock` files | Extraction and `ONLINE` output directories | These are vLLM write artifacts, not indexed sample files. A `.lock` marker is not a tensor. Training reads the indexed `hs_*.safetensors` files, so you do not need to remove these files to train. |
| `ONLINE` training progress stalls | `ONLINE` job | Training can wait for hidden states from the sidecar. Check the sidecar logs as well as the training logs, and keep the sidecar running until the job finishes. |
| Resume does not start from a saved checkpoint | `TRAIN_ONLY`, `OFFLINE`, and `ONLINE` | Confirm that a numbered checkpoint exists under the output directory and that `resume_from_checkpoint=True` is set in `SpeculatorConfig`. If no numbered checkpoint exists, training starts from epoch 0. `DATA_ONLY` has no training to resume. |
| `OFFLINE` training does not start | `OFFLINE` job | Look for `Data extraction complete. Hidden states saved to` in the logs, then check for training epochs and validation in the same job. |

## Related references {.section}

For the meaning of the output files, see [draft-model-training-output-artifacts.md](draft-model-training-output-artifacts.md). For the resume procedure, see [resume-an-interrupted-draft-model-training-job.md](resume-an-interrupted-draft-model-training-job.md). For the on-demand hidden-state behavior, see [train-a-draft-model-with-on-demand-hidden-states.md](train-a-draft-model-with-on-demand-hidden-states.dita).

## Additional resources

-   [Draft model training output artifacts](draft-model-training-output-artifacts.md)
-   [Resume an interrupted draft model training job](resume-an-interrupted-draft-model-training-job.md)
-   [Train a draft model with on-demand hidden states](train-a-draft-model-with-on-demand-hidden-states.dita)
