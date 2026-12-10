---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Training Hub in OpenShift AI {#training-hub-in-openshift-ai}

On OpenShift AI, you can run Training Hub training in an interactive mode where training runs directly in your notebook environment. This single in-workbench pod approach gives you fast iteration for small experiments, immediate feedback during development, and easy debugging. You can inspect variables, logs, and intermediate artifacts in real time.

To run in-workbench training, use the **Training \| Jupyter \| PyTorch \| CUDA \| Python** notebook image. This image is pre-packaged with all the libraries and dependencies required by Training Hub. All included packages are curated and distributed through the Red Hat package index, ensuring they are tested, supported, and kept up to date. You can start training without installing additional packages.

For comprehensive tutorials on fine tuning with Training Hub, follow the guided examples in the additional resources.

## Additional resources

-   [SFT Fine-Tuning with Kubeflow Training on OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/sft)
-   [OSFT Continual Learning on Red Hat OpenShift AI](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/osft)
-   [LoRA/QLoRA Fine-Tuning with Training Hub](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/lora)
-   [GRPO/RLVR Fine-Tuning with Training Hub](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/grpo)
