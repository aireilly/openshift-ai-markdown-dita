---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Choose a draft model training path {#choose-a-draft-model-training-path}

You can choose among three training paths that differ in GPU use, storage, and whether extracted hidden states are reused. Compare them to select the path that fits your cluster.

## How the notebook, jobs, storage, and vLLM fit together {.section}

In a workbench notebook, you select a verifier model and a dataset, configure `SpeculativeDecodingTrainer`, and submit TrainJobs with the Kubeflow SDK. The jobs run in cluster pods. They read inputs from a shared persistent volume claim and write extracted inputs and checkpoints back to it. A workbench mounts the same claim, so you can inspect the results from JupyterLab without copying files.

vLLM serves the verifier model and produces the hidden states that the draft model learns from. Depending on the path, the SDK either starts vLLM as a sidecar in the job pod or connects to a vLLM service that you operate. The notebook does not perform training, and the workbench does not need a GPU for the job to run on a GPU node.

## Reuse extracted states with DATA\_ONLY and TRAIN\_ONLY {.section}

`DATA_ONLY` prepares the dataset and extracts hidden states through either a managed vLLM sidecar or an existing vLLM service. `TRAIN_ONLY` then trains from those stored inputs.

Choose this path to try different training settings without repeating extraction. The two stages run in turn, so you do not need GPU capacity for extraction and training at the same time. Hidden states must be stored and read from disk during training, which increases storage use and training input time.

If a prepared dataset and indexed hidden states already exist on shared storage, you can run `TRAIN_ONLY` directly.

## Extract and train in one job with OFFLINE {.section}

A single `OFFLINE` TrainJob uses an existing vLLM service to extract and save hidden states, then trains from them. Training starts automatically after extraction finishes, and you do not submit a second job.

Choose this path when you already operate an extraction-ready vLLM service and want one job for both stages. Training GPUs remain allocated during extraction, and the external service retains its own resources until you stop it. The saved states can still be reused later with `TRAIN_ONLY`.

The SDK does not start a vLLM sidecar and does not manage the external service. The service and the job must use the same PVC in the same project.

## Generate states during training with ONLINE {.section}

A single `ONLINE` TrainJob uses a managed vLLM sidecar to generate hidden states as training and validation samples are loaded. It does not save a reusable set of indexed hidden states.

Choose this path when you want the SDK to manage vLLM and do not need to reuse extracted states. It avoids retaining a complete hidden-state dataset, but it requires verifier and training GPU capacity at the same time. Training can wait for generation, and revisited samples require generation again.

## Trade-offs between training paths {.section}

Training involves collecting the verifier model's hidden states and using them to train the draft model. Choose a path based on your GPU capacity, storage, and need to reuse extracted states.

**Training path comparison**

| Training path | How it runs | Benefit | Trade-off | Choose when |
|---|---|---|---|---|
| `DATA_ONLY` then `TRAIN_ONLY` | Separate extraction and training jobs. Extraction uses a managed sidecar or an external service, and training reads saved states. | Extract once and reuse the inputs across training experiments. GPU capacity is used for each stage in turn. | Hidden states require shared storage and must be read from disk during training. | You want to try several training settings with the same data, verifier model, and extraction layers. |
| `OFFLINE` | One job extracts and saves states through an external vLLM service, then trains. | One submission completes both stages, and saved states can be reused with `TRAIN_ONLY`. | Requires storage for states. Training GPUs remain allocated during extraction, and the external service retains its resources until stopped. | You already have an extraction-ready vLLM service and want a single job. |
| `ONLINE` | One job uses a managed vLLM sidecar to generate states as training and validation samples are loaded. | Avoids retaining a complete hidden-state dataset. | Verifier and training GPUs are needed at the same time. Training can wait for generation, and revisited samples require generation again. | You want managed vLLM and do not need reusable hidden states. |

## Storage rule of thumb {.section}

All paths require shared storage for datasets and outputs. `ONLINE` reduces hidden-state storage requirements but still needs storage for datasets, checkpoints, and any regenerated responses. If you want to extract once and reuse hidden states across experiments, choose `DATA_ONLY` followed by `TRAIN_ONLY`.

!!! note
    For the examples in this guide, use the same claim in every PVC URI, including model, dataset, input, and output paths.

## Additional resources

-   [Draft model training modes and resume behavior](draft-model-training-modes.md)
-   [Extract hidden states with a managed vLLM sidecar](extract-hidden-states-with-a-managed-vllm-sidecar.md)
-   [Train a draft model from saved hidden states](train-a-draft-model-from-saved-hidden-states.md)
-   [Extract hidden states and train in one offline job](extract-hidden-states-and-train-in-one-offline-job.dita)
-   [Train a draft model with on-demand hidden states](train-a-draft-model-with-on-demand-hidden-states.dita)
