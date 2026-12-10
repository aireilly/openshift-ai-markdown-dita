---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distribute training jobs by using the Kubeflow Trainer {#distribute-training-jobs}

If you want to implement distributed training across multiple nodes to meet the needs of your training workloads, you can use the Kubeflow Trainer.

The Kubeflow Trainer abstracts the underlying infrastructure complexity of distributed training and fine-tuning of models. The iterative process of fine-tuning significantly reduces the time and resources required compared to training models from scratch.

For more information about the Kubeflow Trainer, see the *Working with distributed workloads* guide. After you submit training jobs, you can view and monitor them from the **Training jobs** page in the OpenShift AI dashboard.

**Distributed fine-tuning with Training Hub and Kubeflow Trainer**

The Kubeflow Trainer supports distributed fine-tuning by using Training Hub, abstracting the complexity of distributed training. It seamlessly manages scaling and orchestration for you, allowing you to focus on your domain-specific fine-tuning logic by using the simplified Training Hub APIs.

Guided examples for fine-tuning with Training Hub using distributed nodes with the Kubeflow Trainer are available in the Red Hat AI examples repository.

## Additional resources

-   [Running Training Operator-based distributed training workloads](running-kfto-based-distributed-training-workloads.md)
-   [SFT Fine-Tuning with Kubeflow Training on OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/rhoai-3.3/training-hub/sft)
-   [OSFT Continual Learning on Red Hat OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/osft)
-   [LoRA/QLoRA Fine-Tuning with Training Hub](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/lora)
-   [GRPO/RLVR Fine-Tuning with Training Hub](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/grpo)
