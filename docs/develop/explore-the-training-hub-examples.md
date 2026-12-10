---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Explore Training Hub examples {#explore-the-training-hub-examples}

The Training Hub repository hosts the following cookbooks for using different LLM algorithms:

## Prerequisites

-   Install the Training Hub library as described in [Set up your working environment](set-up-your-working-environment.md).

## About this task

Supervised Fine-tuning \(SFT\)
:   Adapt a pre-trained model to a specific task or domain by training on labeled input-output examples

Orthogonal Subspace Fine-tuning \(OSFT\) or Continual Learning
:   Post-train a fine-tuned model to expand its knowledge on new data

Low-Rank Adaptation \(LoRA\) or Quantized Low-Rank Adaptation \(QLoRA\)
:   Fine-tune a model efficiently by training a small number of additional parameters while keeping the original model weights frozen

Group Relative Policy Optimization \(GRPO\)
:   Improve model performance on verifiable tasks such as tool-calling, code generation, and math reasoning without demonstration data

Access the Training Hub cookbooks from a workbench within your OpenShift AI project.

To get started with Training Hub, explore the provided examples.

## Procedure

1.  To access Training Hub examples, clone the [Training Hub Git repository](https://github.com/Red-Hat-AI-Innovation-Team/training_hub):

    -   To clone the [`https://github.com/Red-Hat-AI-Innovation-Team/training_hub.git`](https://github.com/Red-Hat-AI-Innovation-Team/training_hub.git) repository from JupyterLab, follow the steps in [Clone an example Git repository](clone-an-example-git-repository.md).
    -   To create a local clone of the repository, run the following command:

        ```bash
        git clone https://github.com/Red-Hat-AI-Innovation-Team/training_hub
        ```

2.  Go to the [**examples**](https://github.com/Red-Hat-AI-Innovation-Team/training_hub/tree/main/examples) directory to view Training Hub notebooks, Python scripts, and documentation.

    -   For a quick overview and descriptions of the supported algorithms and features, with links to examples and getting started code, see the top-level `README` file.
    -   For detailed parameter documentation, see the `docs` directory.
    -   For hands-on learning with the interactive notebooks, see the `notebooks` directory.
    -   For pre-written, configurable python scripts to run training algorithms with various language models, see the `scripts` directory.
