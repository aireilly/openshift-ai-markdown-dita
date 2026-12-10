---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Run Training Operator-based distributed training workloads {#running-kfto-based-distributed-training-workloads}

To reduce the time needed to train a Large Language Model \(LLM\), you can run the training job in parallel. In Red Hat OpenShift AI, the Kubeflow Training Operator and Kubeflow Training Operator Python Software Development Kit \(Training Operator SDK\) simplify the job configuration.

You can use the Training Operator and the Training Operator SDK to configure a training job in a variety of ways. For example, you can use multiple nodes and multiple GPUs per node, fine-tune a model, or configure a training job to use Remote Direct Memory Access \(RDMA\).
