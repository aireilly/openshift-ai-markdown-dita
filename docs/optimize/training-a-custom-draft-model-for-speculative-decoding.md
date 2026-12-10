---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Train a custom draft model for speculative decoding {#training-a-custom-draft-model-for-speculative-decoding}

You can train a custom EAGLE3 draft model in Red Hat OpenShift AI 3.6 so that a smaller model proposes tokens for your existing verifier model and can reduce text-generation latency.

## What you accomplish {.section}

Speculative decoding uses a small draft model, also called a speculator, to propose tokens that a larger verifier model checks together in a single pass. A draft model that matches your verifier model and workload can reduce the time needed to generate a response without changing the verifier model's weights.

You run the workflow from a workbench notebook. The notebook uses the Kubeflow SDK and the Speculators library to configure a `SpeculativeDecodingTrainer` object. The SDK submits TrainJobs that run in cluster pods, read inputs from a shared persistent volume claim, and write extracted inputs and checkpoints back to that claim. You inspect the results from the same workbench.

After training, you can evaluate the draft model and serve it with its verifier model. Evaluation and serving use example workflows that are separate from the supported training workflow.

## Training paths {.section}

The SDK provides four modes that form three training paths. Each path differs in when vLLM generates hidden states, whether those states are saved for reuse, and whether the SDK manages vLLM.

-   **Reuse extracted states:** A `DATA_ONLY` job prepares the dataset and extracts hidden states, and a later `TRAIN_ONLY` job trains from those saved inputs. Choose this path to try several training settings without repeating extraction.
-   **Extract and train in one job:** A single `OFFLINE` TrainJob extracts hidden states through an existing vLLM service and then trains the draft model. Choose this path when you already operate an extraction-ready vLLM service.
-   **Generate states during training:** A single `ONLINE` TrainJob uses a managed vLLM sidecar to generate hidden states as samples are loaded. Choose this path when you want the SDK to manage vLLM and do not need reusable hidden states.

For a comparison of the paths, see Choose a draft model training path.

## Scope in Red Hat OpenShift AI 3.6 {.section}

EAGLE3 is the only draft-model architecture available for training in Red Hat OpenShift AI 3.6. DFlash, MTP, and P-EAGLE are not available in this release.

The training workflow supports NVIDIA GPUs only. AMD GPUs are not supported for this workflow.

For the complete list of supported configurations, see Supported configurations and limitations for draft model training.

!!! note
    Roadmap statements about later releases are not product commitments. Plan your work on the capabilities that the current release documents.

## Additional resources

-   [Speculative decoding and draft models](speculative-decoding-and-draft-models.md)
-   [Choose a draft model training path](choose-a-draft-model-training-path.md)
-   [Supported configurations and limitations for draft model training](draft-model-training-supported-configurations.md)
-   [Evaluate a trained draft model](evaluate-a-trained-draft-model.md)
