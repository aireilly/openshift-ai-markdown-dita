---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# GPU distribution guidelines for training jobs {#gpu-distribution-guidelines-for-training-jobs}

How you distribute GPUs across nodes affects storage usage, checkpoint download times, and training performance. When using S3 storage, each pod independently downloads the model and checkpoints to its local `emptyDir` volume. Minimizing the number of pods reduces the total storage consumed and the number of redundant downloads.

Consider the following two configurations for training with six GPUs:

**Less efficient configuration \(6 pods, 1 GPU each\)**

```python
trainer = TransformersTrainer(
    func=train_fn,
    num_nodes=6,
    resources_per_node={
        "nvidia.com/gpu": 1,
        "memory": "64Gi",
        "cpu": "4",
    },
    output_dir="s3://my-bucket/llama3-fine-tune",
)
```

**More efficient configuration \(2 pods, 3 GPUs each\)**

```python
trainer = TransformersTrainer(
    func=train_fn,
    num_nodes=2,
    resources_per_node={
        "nvidia.com/gpu": 3,
        "memory": "192Gi",
        "cpu": "12",
    },
    output_dir="s3://my-bucket/llama3-fine-tune",
)
```

The second configuration is more efficient for the following reasons:

-   **Fewer model downloads**: Each pod downloads the full model to its local cache. With two pods, the model is downloaded twice instead of six times. This reduces startup time and network bandwidth consumption.
-   **Fewer checkpoint downloads on resume**: When resuming training from an S3 checkpoint, each pod downloads the checkpoint independently. Fewer pods means fewer redundant downloads.
-   **Faster intra-pod communication**: GPUs within the same pod communicate via high-bandwidth NVLink or PCIe using P2P or CUMEM, which is faster than inter-pod communication over the network using NCCL over TCP or Socket. Packing more GPUs in each pod maximizes the proportion of communication that uses the fast intra-pod path.
-   **Less total local storage consumed**: Each pod requires its own `emptyDir` volume for model cache, checkpoints, and checkpoint staging. Fewer pods means less total node storage consumed.

When possible, maximize the number of GPUs per node to reduce the total number of pods in your training job.
