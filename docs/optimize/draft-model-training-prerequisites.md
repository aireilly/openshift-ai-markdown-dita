---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Draft model training prerequisites {#draft-model-training-prerequisites}

Confirm the product version, cluster components, GPUs, storage, and model access that draft model training requires in Red Hat OpenShift AI before you prepare a project.

## Product version and permissions {.section}

Red Hat OpenShift AI 3.6 EA1 or later must be available to you. You need permission to use or create a project, create a workbench, and submit TrainJobs. You do not need cluster-administrator privileges.

For the permission details, see [draft-model-training-permissions.md](draft-model-training-permissions.md).

## Cluster components {.section}

Your cluster must have Kubeflow Trainer enabled in the DataScienceCluster. For the procedure to check and update the installation status of Red Hat OpenShift AI components, see the component status documentation.

The cluster must also have the ClusterTrainingRuntimes that the modes use.

The table below is intentionally limited to the two runtimes that this workflow adds. For what each training mode does, see [draft-model-training-modes.md](draft-model-training-modes.md), which is the reference for mode behavior.

**Required ClusterTrainingRuntimes**

| ClusterTrainingRuntime | Used by |
|---|---|
| `vllm-extract-cuda` | `DATA_ONLY` with a managed vLLM sidecar, and `ONLINE`. |
| `speculator-model-opt-cuda` | `TRAIN_ONLY`, `OFFLINE`, and `DATA_ONLY` with an external vLLM endpoint. |

## GPU and storage {.section}

The cluster must have NVIDIA GPU worker nodes with enough CPU, memory, and project quota for the example you run. AMD GPUs are not supported for this workflow.

You need a storage class that supports read-write-many access. The workbench and the training pods share one PVC, and that claim must be mountable by more than one pod at a time. The workbench, the TrainJobs, the extracted inputs, and the checkpoints all use the same claim. For the path conventions, see [shared-storage-and-pvc-paths.md](shared-storage-and-pvc-paths.md).

## Model and dataset access {.section}

You need access to a verifier model and to a training dataset. The verifier model can be a Hugging Face model ID or a model that is already downloaded to the shared PVC. The dataset can be one of the built-in datasets or a custom JSON or JSONL file on the PVC. For the dataset options, see [select-a-training-dataset.md](select-a-training-dataset.md).

If you download a gated verifier model from Hugging Face, you also need an access token with permission to download it. Pass the token to the job through the `HF_TOKEN` environment variable.

## Prerequisites by training path {.section}

Use this table to confirm the additional prerequisites for the path you intend to run.

**Additional prerequisites for each training path**

| Training path | Additional prerequisites | Runtime |
|---|---|---|
| `DATA_ONLY` with a managed sidecar, then `TRAIN_ONLY` | A verifier model that fits on one GPU. No external service is required. | `vllm-extract-cuda`, then `speculator-model-opt-cuda` |
| `DATA_ONLY` with an external endpoint, then `TRAIN_ONLY` | A vLLM service configured for hidden-state extraction. The service and the job must use the same PVC in the same project. The service must write to the configured hidden-state directory. | `speculator-model-opt-cuda` |
| `OFFLINE` | A vLLM service configured for hidden-state extraction, on the same project and PVC as the job. The service must be reachable during extraction. | `speculator-model-opt-cuda` |
| `ONLINE` | Capacity for the verifier model and the training workload on GPUs at the same time, because the sidecar runs throughout the job. | `vllm-extract-cuda` |

For help selecting a path, see [choose-a-draft-model-training-path.md](choose-a-draft-model-training-path.md). After you confirm the prerequisites, continue with [prepare-a-project-for-draft-model-training.md](prepare-a-project-for-draft-model-training.md).

<related-links>
&#10;    <link href="draft-model-training-permissions.md" format="markdown">&#10;      <linktext>Draft model training permissions</linktext>&#10;    </link>&#10;    <link href="prepare-a-project-for-draft-model-training.md" format="markdown">&#10;      <linktext>Prepare a project for draft model training</linktext>&#10;    </link>&#10;    <link href="create-a-workbench-with-shared-storage.md" format="markdown">&#10;      <linktext>Create a workbench with shared storage</linktext>&#10;    </link>&#10;    <link href="shared-storage-and-pvc-paths.md" format="markdown">&#10;      <linktext>Shared storage and PVC paths for draft model training</linktext>&#10;    </link>&#10;    <link href="draft-model-training-modes.md" format="markdown">&#10;      <linktext>Draft model training modes and resume behavior</linktext>&#10;    </link>&#10;    <link keyref="rhoai-enable-kubeflow-trainer">&#10;      <linktext>Update the installation status of Red Hat OpenShift AI components</linktext>&#10;    </link>&#10;  
</related-links>
