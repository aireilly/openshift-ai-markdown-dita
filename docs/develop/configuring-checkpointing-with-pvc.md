---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure checkpointing with a PersistentVolumeClaim {#configuring-checkpointing-with-pvc}

Configure Kubeflow Trainer v2 to save model checkpoints to a PersistentVolumeClaim \(PVC\). When you specify a PVC as the checkpoint destination, all training pods share the same storage, and the SDK handles mounting automatically.

## Prerequisites

-   You have a PVC with the ReadWriteMany \(RWX\) access mode in the same namespace as the training job.
-   The PVC has enough capacity to store your model checkpoints.

## Procedure

1.  Specify a PVC as the checkpoint destination in your `TransformersTrainer` configuration, as shown in the following example:

    ```python
    from kubeflow.trainer.rhai.transformers import TransformersTrainer
    
    trainer = TransformersTrainer(
        func=train_fn,
        num_nodes=2,
        resources_per_node={
            "nvidia.com/gpu": 2,
            "memory": "128Gi",
            "cpu": "8",
        },
        output_dir="pvc://my-checkpoints-pvc/llama3-fine-tune",
    )
    ```

    In this configuration, all training pods read checkpoints from and write checkpoints to the shared PVC. No additional storage provisioning is required beyond the PVC itself.
