---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Fine-tuning with Kubeflow Trainer v2 {#fine-tuning-a-model-by-using-kubeflow-trainerv2}

Fine-tuning is the process of customizing a Large Language Model \(LLM\) for a specific task by using labelled data. You can use Kubeflow Trainer v2 with Training Hub runtimes and the Kubeflow Python SDK to fine-tune LLMs in Red Hat OpenShift AI.

Red Hat OpenShift AI supports the following fine-tuning algorithms through Training Hub:

Orthogonal Subspace Fine-Tuning \(OSFT\)
:   Enables continual learning of pre-trained or instruction-tuned models without catastrophic forgetting. OSFT does not require a supplementary dataset to maintain the distribution of the original model.

Supervised Fine-Tuning \(SFT\)
:   Standard fine-tuning for task adaptation using PyTorch Fully Sharded Data Parallel \(FSDP\) to distribute training across multiple GPUs and nodes.
