---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Fine-tune a model with the Training Operator {#fine-tuning-a-model-by-using-kubeflow-training}

*Supervised fine-tuning* \(SFT\) is the process of customizing a Large Language Model \(LLM\) for a specific task by using labelled data. In this example, you use the Kubeflow Training Operator and Kubeflow Training Operator Python Software Development Kit \(Training Operator SDK\) to supervise fine-tune an LLM in Red Hat OpenShift AI, by using the Hugging Face SFT Trainer.

Optionally, you can use Low-Rank Adaptation \(LoRA\) to efficiently fine-tune large language models. LoRA optimizes computational requirements and reduces memory footprint, enabling you to fine-tune on consumer-grade GPUs. With SFT, you can combine PyTorch Fully Sharded Data Parallel \(FSDP\) and LoRA to enable scalable, cost-effective model training and inference, enhancing the flexibility and performance of AI workloads within OpenShift environments.
