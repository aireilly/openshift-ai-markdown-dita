---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run the fine-tuning job {#running-the-fine-tuning-job}

When you run a training job to tune a model, you must specify the resources needed, and provide any authorization credentials required.

## Prerequisites

-   You can access an OpenShift cluster that has sufficient worker nodes with supported accelerators to run your training or tuning job.

    The example fine-tuning job requires 8 worker nodes, where each worker node has 64 GiB memory, 4 CPUs, and 1 NVIDIA GPU.

-   You can access a workbench that is suitable for distributed training, as described in [Creating a workbench for distributed training](creating-a-workbench-for-distributed-training.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.
-   You have access to a model.
-   You have access to data that you can use to train the model.
-   You have configured the fine-tuning job as described in [Configuring the fine-tuning job](configuring-the-fine-tuning-job.md).
-   You can access a dynamic storage provisioner that supports ReadWriteMany \(RWX\) Persistent Volume Claim \(PVC\) provisioning, such as [Red Hat OpenShift Data Foundation](https://www.redhat.com/fr/technologies/cloud-computing/openshift-data-foundation).
-   A `PersistentVolumeClaim` resource named `shared` with RWX access mode is attached to your workbench.
-   You have a Hugging Face account and access token. For more information, search for "user access tokens" in the [Hugging Face documentation](https://huggingface.co/docs).

## About this task

!!! note
    The code in this procedure specifies how to run the example fine-tuning job. If you have the specified resources, you can run the example code without editing it.

    Alternatively, you can modify the example code to specify the appropriate details for your fine-tuning job.

## Procedure

1.  Open the workbench, as follows:

    1.  Log in to the Red Hat OpenShift AI web console.

    2.  Click **Projects** and click your project.

    3.  Click the **Workbenches** tab. If your workbench is not already running, start the workbench.

    4.  Click the **Open** link to open the IDE in a new window.

2.  Click **File → Open**, and open the Jupyter notebook that you used to configure the fine-tuning job.

3.  Create a cell to run the job, and add the following content:

    ```
    client.create_job(
        job_kind="PyTorchJob",
        name="sft",
        train_func=main,
        num_workers=8,
        num_procs_per_worker="1",
        resources_per_worker={
            "nvidia.com/gpu": 1,
            "memory": "64Gi",
            "cpu": 4,
        },
        base_image="registry.redhat.io/rhoai/odh-training-cuda128-torch28-py312-rhel9:v3.0",
        env_vars={
            # Hugging Face
            "HF_HOME": "/mnt/shared/.cache",
            "HF_TOKEN": "",
            # CUDA
            "PYTORCH_CUDA_ALLOC_CONF": "expandable_segments:True",
            # NCCL
            "NCCL_DEBUG": "INFO",
            "NCCL_ENABLE_DMABUF_SUPPORT": "1",
        },
        packages_to_install=[
            "tensorboard",
        ],
        parameters=parameters,
        volumes=[
            V1Volume(name="shared",
                persistent_volume_claim=V1PersistentVolumeClaimVolumeSource(claim_name="shared")),
        ],
        volume_mounts=[
            V1VolumeMount(name="shared", mount_path="/mnt/shared"),
        ],
    )
    ```

4.  Edit the `HF_TOKEN` value to specify your Hugging Face access token.

    Optional: If you specify a different model, and your model is not a gated model from the Hugging Face Hub, remove the `HF_HOME` and `HF_TOKEN` entries.

5.  Optional: Edit the other content to specify the appropriate values for your environment, as follows:

    1.  Edit the `num_workers` value to specify the number of worker nodes.

    2.  Update the `resources_per_worker` values according to the job requirements and the resources available.

    3.  The example provided is for NVIDIA GPUs. If you use AMD accelerators, make the following additional changes:

        <div>

        -   In the `resources_per_worker` entry, change `nvidia.com/gpu` to `amd.com/gpu`
        -   Change the `base_image` value to `registry.redhat.io/rhoai/odh-training-cuda128-torch28-py312-rhel9:v3.0`
        -   Remove the `CUDA` and `NCCL` entries

        </div>
    4.  If the RWX `PersistentVolumeClaim` resource that is attached to your workbench has a different name instead of `shared`, update the following values to replace `shared` with your PVC name:

        <div>

        -   In this cell, update the `HF_HOME` value.
        -   In this cell, in the `volumes` entry, update the PVC details:
            -   In the `V1Volume` entry, update the `name` and `claim_name` values.
            -   In the `volume_mounts` entry, update the `name` and `mount_path` values.
        -   In the cell where you set the training parameters, update the `output_dir` value.

            For more information about setting the training parameters, see [Configuring the fine-tuning job](configuring-the-fine-tuning-job.md).

        </div>

6.  Run the cell to run the job.


## Verification

View the progress of the job as follows:

1.  Create a cell with the following content:

    ```
    client.get_job_logs(
        name="sft",
        job_kind="PyTorchJob",
        follow=True,
    )
    ```

2.  Run the cell to view the job progress.
