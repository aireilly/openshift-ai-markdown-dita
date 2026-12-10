---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Supported configurations and limitations for draft model training {#draft-model-training-supported-configurations}

Review the draft-model architectures, GPU platforms, runtimes, and scope limits that apply to draft model training in Red Hat OpenShift AI 3.6 before you configure a job.

## Training architectures {.section}

The training workflow supports one draft-model architecture in Red Hat OpenShift AI 3.6. Select `SpeculatorType.EAGLE3` in the trainer configuration.

**Draft-model architecture support**

| Architecture | Status in Red Hat OpenShift AI 3.6 |
|---|---|
| `EAGLE3` | Available for this workflow. This is the only architecture you can train in this release. |
| `DFlash` | Not available in this release. |
| `MTP` | Not available in this release. |
| `P-EAGLE` | Not available in this release. |

!!! note
    Statements about later releases are forward-looking and unconfirmed. Do not plan production work on an architecture that the current release does not document as available.

## GPU platforms {.section}

The training workflow supports NVIDIA GPUs. AMD GPUs are not supported for this workflow.

The CUDA-based examples recommend Ampere-based or newer GPUs. For per-mode GPU allocations and for CPU, memory, and storage sizing, see [Hardware requirements in the AI Examples guide][ai-examples-hardware].

The tutorial examples were tested on AWS `g6e.8xlarge` GPU workers, each with one NVIDIA L40S GPU and 48 GB of GPU memory. For the instance specifications, see [AWS G6e specifications][aws-g6e].

## Runtimes and modes {.section}

Each mode uses a specific ClusterTrainingRuntime. Use the runtime that matches the mode and the vLLM option you configured.

This table covers runtime selection only. For what each mode does and how resume behaves, see [draft-model-training-modes.md](draft-model-training-modes.md); that topic is the reference for mode behavior, and this topic does not repeat it.

**Runtime selection by mode**

| Mode | Runtime | Notes |
|---|---|---|
| `DATA_ONLY` with a managed vLLM sidecar | `vllm-extract-cuda` | The SDK starts vLLM in the extraction job pod. The managed sidecar currently supports one GPU. |
| `DATA_ONLY` with an external vLLM endpoint | `speculator-model-opt-cuda` | The service and the extraction job must use the same PVC in the same project. |
| `TRAIN_ONLY` | `speculator-model-opt-cuda` | Trains from saved inputs. The job does not run vLLM. |
| `OFFLINE` | `speculator-model-opt-cuda` | Extracts through an external vLLM service and then trains in the same job. |
| `ONLINE` | `vllm-extract-cuda` | The SDK starts and manages the vLLM sidecar for the duration of the job. |

## Scope limits {.section}

The supported workflow in this documentation covers data preparation, training, and checkpoint verification. Evaluation, serving, and external vLLM templates are provided in the AI Examples repository as examples. They are not officially supported procedures.

The evaluation and serving examples do not replace the supported product documentation for deploying models or for governing model access.

<related-links>
&#10;    <link href="draft-model-training-modes.md" format="markdown">&#10;      <linktext>Draft model training modes and resume behavior</linktext>&#10;    </link>&#10;    <link keyref="ai-examples-hardware">&#10;      <linktext>Hardware requirements in the AI Examples guide</linktext>&#10;    </link>&#10;    <link keyref="aws-g6e">&#10;      <linktext>AWS G6e specifications</linktext>&#10;    </link>&#10;  
</related-links>
