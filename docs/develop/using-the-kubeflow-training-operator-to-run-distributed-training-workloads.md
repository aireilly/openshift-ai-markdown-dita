---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Run distributed training with the Training Operator {#using-the-kubeflow-training-operator-to-run-distributed-training-workloads}

You can use the Training Operator `PyTorchJob` API to configure a `PyTorchJob` resource so that the training job runs on multiple nodes with multiple GPUs.

You can store the training script in a `ConfigMap` resource, or include it in a custom container image.
