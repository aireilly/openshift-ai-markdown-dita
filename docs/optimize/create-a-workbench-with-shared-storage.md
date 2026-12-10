---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a workbench with shared storage {#create-a-workbench-with-shared-storage}

Create a workbench with the training image and a read-write-many shared volume that training pods can mount, so you can submit draft model training jobs from a notebook.

## Prerequisites

-   You selected a project, as described in [prepare-a-project-for-draft-model-training.md](prepare-a-project-for-draft-model-training.md).
-   A storage class that supports read-write-many access is available in the cluster.

## About this task

You run the draft model training workflow from a workbench notebook. Attach a shared PVC so the workbench can inspect the files that TrainJobs write. The same claim can hold the verifier model, a custom dataset, extracted hidden states, and draft model checkpoints.

The workbench does not perform training. It submits training jobs and monitors progress, and training runs in the job pods.

## Procedure

1.  In your project, click the **Workbenches** tab and click **Create a workbench**.

2.  Enter a name for the workbench.

3.  For the workbench image, select `Training | Jupyter | PyTorch | CUDA | Python`.

4.  Select a workbench size.

    The example uses 2 CPU cores and 8 GiB of memory. A GPU is not required for submitting and monitoring training jobs.

5.  In the shared storage section, create new storage or select existing shared storage.

    -   If you create storage, select a storage class that supports RWX access and specify the storage size.
    -   If you select existing storage, verify that it supports RWX access.

    The example uses 100 GiB of shared storage with the Qwen3-0.6B verifier model. Adjust the size for your verifier model, hidden states, checkpoints, and trained draft model.

6.  Record the PVC claim name.

    You use the claim name in trainer paths such as `pvc://claim/path`. For example, with a claim named `shared`, set `output_dir="pvc://shared/speculator/run-01"`. For the path rules, see [shared-storage-and-pvc-paths.md](shared-storage-and-pvc-paths.md).

7.  Review the workbench and storage settings, then click **Create workbench**.

    Wait until the workbench status is **Running**, confirm that the shared storage is attached, then click **Open** to start JupyterLab.

8.  In JupyterLab, locate the mounted PVC directory and record its workbench path.

    Create and delete a temporary file in the directory to confirm that the workbench can write to it.

    The workbench is running, JupyterLab opens, and the shared storage accepts writes.


## Verification

The workbench is running with the selected training image and an RWX shared PVC attached. JupyterLab can read and write files on the claim.

## Next steps

Continue with [open-the-draft-model-training-notebook.md](open-the-draft-model-training-notebook.md) to clone the examples and open the notebook for your training path.

## Additional resources

-   [Open the draft model training notebook](open-the-draft-model-training-notebook.md)
-   [Shared storage and PVC paths for draft model training](shared-storage-and-pvc-paths.md)
