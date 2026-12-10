---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# S3 checkpointing workflow {#s3-checkpointing-workflow}

When you configure S3 as the checkpoint storage, the SDK uses a local-first architecture. Checkpoints are saved to local storage on each pod first, then uploaded to S3 in the background. This design avoids blocking GPU training during upload operations.

![S3 checkpointing workflow diagram](../images/how-s3-checkpointing-works.png)

The SDK automatically provisions an `emptyDir` volume on each training pod for local checkpoint staging. The volume uses the local disk of the node. Kubernetes creates the volume when the pod starts and deletes it when the pod terminates.

The checkpointing lifecycle follows these phases:

1.  **Training start \(resume\)**: If a previous checkpoint exists in S3, the SDK downloads it to local storage and automatically resumes training from the latest valid checkpoint.
2.  **During training \(periodic save\)**: Hugging Face Transformers saves checkpoints to local storage at intervals configured by `save_steps`. The SDK moves completed checkpoints to a staging directory and uploads them to S3 using a background thread. Training continues immediately without waiting for the upload to finish.
3.  **Preemption or termination \(JIT save\)**: If the pod receives a `SIGTERM` signal, the SDK saves the current training state at the next safe synchronization point before the job exits. The SDK then uploads the JIT checkpoint to S3.
4.  **Training end \(final upload\)**: The SDK waits for any pending uploads to complete, then uploads the final trained model artifacts to S3.
