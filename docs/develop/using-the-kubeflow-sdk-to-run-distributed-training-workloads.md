---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distributed training with the Kubeflow SDK {#using-the-kubeflow-sdk-to-run-distributed-training-workloads-v2}

You can use the Kubeflow Python SDK to create and manage TrainJob resources programmatically from an OpenShift AI workbench. The SDK provides a higher-level interface that handles the creation of the TrainJob resource, configures the distributed training environment, and sets up communication between nodes.

When you use the SDK with Red Hat OpenShift AI trainers \(TransformersTrainer or TrainingHubTrainer\), progress tracking and JIT checkpointing are enabled by default.
