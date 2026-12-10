---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure model checkpointing for distributed training with Kubeflow Trainer V2 {#configuring-model-checkpointing-for-distributed-training-with-kubeflow-trainerv2}

Kubeflow Trainer v2 provides model checkpointing for distributed training jobs on Red Hat OpenShift AI. Checkpointing saves the training state \(model weights, optimizer state, learning rate scheduler, and current training step\) at regular intervals. If a training job is interrupted due to pod preemption, eviction, or node maintenance, training can resume from the latest checkpoint rather than restarting from scratch.

Kubeflow Trainer v2 supports two checkpoint storage backends:

PersistentVolumeClaim \(PVC\)
:   Checkpoints are saved directly to a persistent volume mounted to the training pods.

S3-compatible object storage
:   Checkpoints are saved to fast local storage first, then uploaded to S3 in the background without blocking GPU training. Supported providers include AWS S3, MinIO, Ceph RGW, and IBM Cloud Object Storage.

With both storage backends, the SDK provides Just-In-Time \(JIT\) checkpointing, which automatically saves the training state when a termination signal \(SIGTERM\) is received, ensuring that in-progress training steps are not lost during interruptions.

<related-links>
&#10;    <link format="html" href="https://github.com/red-hat-data-services/red-hat-ai-examples/blob/main/examples/trainer/jit-checkpointing/README.md" scope="external">&#10;      <linktext>JIT checkpointing with PVC example</linktext>&#10;    </link>&#10;    <link format="html" href="https://www.kubeflow.org/docs/components/trainer/" scope="external">&#10;      <linktext>Kubeflow Trainer SDK documentation</linktext>&#10;    </link>&#10;    <link format="html" href="https://huggingface.co/docs/transformers/main_classes/trainer#checkpoints" scope="external">&#10;      <linktext>Hugging Face Transformers checkpointing</linktext>&#10;    </link>&#10;    <link format="html" href="https://kubernetes.io/docs/concepts/storage/volumes/#emptydir" scope="external">&#10;      <linktext>Kubernetes emptyDir volumes</linktext>&#10;    </link>&#10;  
</related-links>
