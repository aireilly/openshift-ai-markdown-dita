---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model fine-tuning with Training Hub and Ray {#fine-tune-models-using-training-hub-and-ray}

If you want to fine-tune large language models on Ray, you can use Training Hub. Training Hub is a Python package that provides a standardized set of fine-tuning algorithms for large language models, and is pre-installed in the Ray CUDA Training Hub runtime image shipped with OpenShift AI. The iterative process of fine-tuning significantly reduces the time and resources required compared to training models from scratch.

Training Hub supports fine-tuning on Ray, abstracting the complexity of configuring and running training jobs. You create and manage Ray clusters by using the CodeFlare SDK, and submit Training Hub fine-tuning jobs as Ray jobs.

Comprehensive tutorials on fine-tuning with Training Hub on Ray are available as guided examples.

## Additional resources

-   [Running Ray-based distributed workloads](running-ray-based-distributed-workloads.md)
-   [SFT Fine-Tuning with Ray on Red Hat OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/sft_ray)
-   [OSFT Continual Learning with Ray on Red Hat OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/osft_ray)
-   [LoRA Fine-Tuning with Ray on Red Hat OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/lora_ray)
-   [GRPO/RLVR Fine-Tuning with Ray on Red Hat OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/grpo_ray)
