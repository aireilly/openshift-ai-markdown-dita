---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a training job by using the Training Operator SDK {#configuring-a-training-job-by-using-the-kfto-sdk}

Before you can run a job to train a model, you must configure the training job. You must set the training parameters, define the training function, and configure the Training Operator SDK.

## Prerequisites

-   You can access an OpenShift cluster that has sufficient worker nodes with supported accelerators to run your training or tuning job.
-   You can access a workbench that is suitable for distributed training, as described in [Creating a workbench for distributed training](creating-a-workbench-for-distributed-training.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.

## About this task

!!! note
    The code in this procedure specifies how to configure an example training job. If you have the specified resources, you can run the example code without editing it.

    Alternatively, you can modify the example code to specify the appropriate configuration for your training job.

## Procedure

1.  Open the workbench, as follows:

    1.  Log in to the Red Hat OpenShift AI web console.

    2.  Click **Projects** and click your project.

    3.  Click the **Workbenches** tab.

    4.  If your workbench is not already running, start the workbench.

    5.  Click the **Open** link to open the IDE in a new window.

2.  Click **File → New → Notebook**.

3.  Create the training function as shown in the following example:

    1.  Create a cell with the following content:

        **Example training function**

        ```
        def train_func():
            import os
            import torch
            import torch.distributed as dist
        
            # Select backend dynamically: 'nccl' for GPU, 'gloo' for CPU
            backend = "nccl" if torch.cuda.is_available() else "gloo"
        
            # Initialize the process group
            dist.init_process_group(backend)
        
            # Get rank and world size
            rank = dist.get_rank()
            world_size = dist.get_world_size()
        
            # Select device dynamically
            device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
        
            # Log rank initialization
            print(f"Rank {rank}/{world_size} initialized with backend '{backend}' on device {device}.")
        
            # Initialize tensor on the selected device
            tensor = torch.zeros(1, device=device)
        
            if rank == 0:
                tensor += 1
                for i in range(1, world_size):
                    dist.send(tensor, dst=i)
            else:
                dist.recv(tensor, src=0)
        
            print(f"Rank {rank}: Tensor value {tensor.item()} on {device}")
        
            # Cleanup
            dist.destroy_process_group()
        ```

        !!! note
            For this example training job, you do not need to install any additional packages or set any training parameters.

            For more information about how to add additional packages and set the training parameters, see [Configuring the fine-tuning job](configuring-the-fine-tuning-job.md).

    2.  Optional: Edit the content to specify the appropriate values for your environment.

    3.  Run the cell to create the training function.

4.  Configure the Training Operator SDK client authentication as follows:

    1.  Create a cell with the following content:

        **Example Training Operator SDK client authentication**

        ```
        from kubernetes import client
        from kubeflow.training import TrainingClient
        from kubeflow.training.models import V1Volume, V1VolumeMount, V1PersistentVolumeClaimVolumeSource
        
        api_server = "<API_SERVER>"
        token = "<TOKEN>"
        
        configuration = client.Configuration()
        configuration.host = api_server
        configuration.api_key = {"authorization": f"Bearer {token}"}
        # Un-comment if your cluster API server uses a self-signed certificate or an un-trusted CA
        #configuration.verify_ssl = False
        api_client = client.ApiClient(configuration)
        client = TrainingClient(client_configuration=api_client.configuration)
        ```

    2.  Edit the `api_server` and `token` parameters to enter the values to authenticate to your OpenShift cluster.

        For information on how to find the server and token details, see [Using the cluster server and token to authenticate](using-the-cluster-server-and-token-to-authenticate.dita).

    3.  Run the cell to configure the Training Operator SDK client authentication.

5.  Click **File &gt; Save Notebook As**, enter an appropriate file name, and click **Save**.


## Verification

1.  All cells run successfully.
