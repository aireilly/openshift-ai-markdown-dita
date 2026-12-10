---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Periodic checkpoint configuration {#periodic-checkpoint-configuration}

The `PeriodicCheckpointConfig` class controls how often Kubeflow Trainer saves checkpoints during training and how many recent checkpoints it retains in local storage.

Pass this configuration to your `TransformersTrainer`:

```python
from kubeflow.trainer import TransformersTrainer, PeriodicCheckpointConfig

checkpoint_config = PeriodicCheckpointConfig(
    save_strategy="steps",   # or "epoch"
    save_steps=50,           # Save every 50 steps
    save_total_limit=2,      # Keep only the 2 most recent checkpoints locally
)

trainer = TransformersTrainer(
    func=train_fn,
    num_nodes=2,
    resources_per_node={"nvidia.com/gpu": 2},
    output_dir="s3://my-bucket/llama3-fine-tune",
    data_connection_name="my-s3-checkpoint-storage",
    periodic_checkpoint_config=checkpoint_config,
)
```

When you configure periodic checkpoints, consider the following guidelines:

-   Avoid setting `save_steps` too low. Periodic checkpoint saves block GPU computation while the checkpoint is being written. Saving too frequently, such as every 5 steps, can significantly slow down training throughput. Choose an interval that balances recovery granularity with training performance.
-   With PVC storage, `save_total_limit` controls how many checkpoints are kept on the PVC. A high `save_total_limit` combined with a frequent save\_steps can fill the PVC quickly. Monitor PVC usage during training.
-   With S3 storage, `save_total_limit` controls only how many checkpoints are retained on the local `emptyDir` volume. Every periodic checkpoint and JIT checkpoint that is uploaded to S3 remains in the S3 bucket permanently. The SDK does not automatically delete old checkpoints from S3. You must manage S3 checkpoint cleanup manually, either through S3 lifecycle policies or by deleting objects from the bucket.
