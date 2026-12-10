---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run a training job by using the Training Operator SDK {#running-a-training-job-by-using-the-kfto-sdk}

When you run a training job to tune a model, you must specify the resources needed, and provide any authorization credentials required.

## Prerequisites

-   You can access an OpenShift cluster that has sufficient worker nodes with supported accelerators to run your training or tuning job.
-   You can access a workbench that is suitable for distributed training, as described in *Creating a workbench for distributed training*.
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.
-   You have enabled your project for Kueue management by applying the `kueue.openshift.io/managed=true` label to the project namespace.
-   You have created resource flavor, cluster queue, and local queue Kueue objects for your project. For more information about creating these objects, see *Configuring quota management for distributed workloads*.
-   You have access to a model.
-   You have access to data that you can use to train the model.
-   You have configured the training job as described in *Configuring a training job by using the Training Operator SDK*.

## About this task

!!! note
    The code in this procedure specifies how to run the example training job. If you have the specified resources, you can run the example code without editing it.

    Alternatively, you can modify the example code to specify the appropriate details for your training job.

## Procedure

1.  Open the workbench, as follows:

    1.  Log in to the Red Hat OpenShift AI web console.
    2.  Click **Projects** and click your project.
    3.  Click the **Workbenches** tab. If your workbench is not already running, start the workbench.
    4.  Click the **Open** link to open the IDE in a new window.
2.  Click **File → Open**, and open the Jupyter notebook that you used to configure the training job.

3.  Create a cell to run the job, and add the following content:

    ```
    from kubernetes import client
    
    # Start PyTorchJob with 2 Workers and 2 GPU per Worker (multi-node, multi-worker job).
    client.create_job(
       name="pytorch-ddp",
       train_func=train_func,
       base_image="registry.redhat.io/rhoai/odh-training-cuda128-torch28-py312-rhel9:v3.0",
       num_workers=2,
       resources_per_worker={"nvidia.com/gpu": "2"},
       packages_to_install=["torchvision==0.19.0"],
       env_vars={"NCCL_DEBUG": "INFO", "TORCH_DISTRIBUTED_DEBUG": "DETAIL"},
       labels={
            "kueue.x-k8s.io/queue-name": "<local-queue-name>",
            "key": "value"
        },
       annotations={"key": "value"}
    )
    ```

4.  Edit the content to specify the appropriate values for your environment, as follows:

    1.  Edit the `num_workers` value to specify the number of worker nodes.

    2.  Update the `resources_per_worker` values according to the job requirements and the resources available.

    3.  Edit the value of the `kueue.x-k8s.io/queue-name` label to match the name of your target `LocalQueue`.

    4.  The example provided is for NVIDIA GPUs. If you use AMD accelerators, make the following additional changes:

        <div>

        -   In the `resources_per_worker` entry, change `nvidia.com/gpu` to `amd.com/gpu`
        -   Change the `base_image` value to `registry.redhat.io/rhoai/odh-training-cuda128-torch28-py312-rhel9:v3.0`
        -   Remove the `NCCL_DEBUG` entry

        </div>

        !!! note
            If the `job_kind` value is not explicitly set, the `TrainingClient` API automatically sets the `job_kind` value to `PyTorchJob`.

5.  Run the cell to run the job.


## Verification

View the progress of the job as follows:

1.  Create a cell with the following content:

    ```
    client.get_job_logs(
        name="pytorch-ddp",
        job_kind="PyTorchJob",
        follow=True,
    )
    ```

2.  Run the cell to view the job progress.

## Additional resources

-   [Creating a workbench for distributed training](creating-a-workbench-for-distributed-training.md)
-   [Configuring quota management for distributed workloads](../administer/configuring-quota-management-for-distributed-workloads.md)
-   [Configuring a training job by using the Training Operator SDK](configuring-a-training-job-by-using-the-kfto-sdk.md)
