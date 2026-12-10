---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# AI Pipelines {#enhancement-3-6-ga-kubeflow-pipelines-support-grpo-fine-tuning-with-lora}

AI Pipelines in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

Kubeflow Pipelines support GRPO fine-tuning with LoRA
:   You can fine-tune language models using reinforcement learning by running a GRPO LoRA fine-tuning pipeline.

    The pipeline automates five stages: dataset preparation and validation, LoRA \(Low-Rank Adaptation\) GRPO training via a Kubeflow TrainJob, RL \(reinforcement learning\) metrics evaluation, promotion-gated model registration that registers the merged model URI and LoRA adapter checkpoint path, and model deployment that creates a KServe InferenceService with vLLM to serve the trained model.

    Two variants are available: [lora\_grpo](https://github.com/red-hat-data-services/pipelines-components/tree/rhoai-3.6/pipelines/training/finetuning/lora_grpo) with full parameter control, and [lora\_grpo\_minimal](https://github.com/red-hat-data-services/pipelines-components/tree/rhoai-3.6/pipelines/training/finetuning/lora_grpo_minimal) with approximately 12 key parameters for fast experimentation. The pipelines follow the same compile-and-import process as existing SFT and LoRA fine-tuning pipelines.

    For more information, see the [GRPO pipeline guide in the red-hat-ai-examples repository](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/pipelines/rhoai-3.6/grpo).
