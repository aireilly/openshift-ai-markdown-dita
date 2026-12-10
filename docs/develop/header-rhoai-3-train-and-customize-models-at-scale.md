---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Train and customize models at scale {#header-rhoai-3-train-and-customize-models-at-scale}

Red Hat AI model customization empowers you to tailor artificial intelligence models to your unique data and operational requirements.

The model customization process involves the training or fine-tuning of pre-existing models with proprietary datasets, followed by their deployment with specific configurations on the Red Hat OpenShift AI platform. This comprehensive approach is facilitated by a powerful suite of integrated toolkits that streamline and accelerate the development of generative AI applications.

The workflow for customizing models includes the following tasks:

Set up your working environment
:   Ensure reliable and secure access to supported libraries with the Red Hat Hosted Python index.

Prepare your data for AI consumption
:   To prepare your data, use Docling, a powerful Python library to transform unstructured data \(such as text documents, images, and audio files\) into structured formats that models can consume.

    To automate data processing tasks, you can build Kubeflow Pipelines \(KFP\).

Generate synthetic data
:   Use the Red Hat AI Synthetic Data Generation \(SDG\) Hub framework to build, compose, and scale synthetic data pipelines with modular blocks. With the SDG Hub, you can extend your synthetic data pipelines with custom blocks to fit your domain, replace ad hoc scripts with the SDG Hub repeatable framework, and scale data generation with asynchronous execution and monitoring.

Train a model by using your prepared data
:   After you prepare your data, use the Red Hat AI Training Hub to simplify and accelerate the process of fine-tuning and customizing a foundation model by using your own data.

    You can extend a base notebook to use distributed training across many nodes by using the Kubeflow Trainer. The Kubeflow Trainer abstracts the underlying infrastructure complexity of distributed training and fine-tuning of models. The iterative process of fine-tuning significantly reduces the time and resources required compared to training models from scratch.

Improve model accuracy with inference-time scaling
:   You can use Inference-time scaling \(ITS\) to improve the quality of model responses by allocating additional compute at inference time. Instead of generating a single response to a prompt, the model generates multiple candidate outputs and uses a selection strategy to return the best one. This approach produces better results without modifying model weights, at the cost of increased compute per query.

Serve and consume a customized model
:   After you customize a model, you can serve your customized models as APIs \(Application Programming Interfaces\). Serving a model as an API enables seamless integration into existing or newly developed applications.

## Additional resources

-   [Set up your working environment](set-up-your-working-environment.md)
-   [Prepare your data for AI consumption](prepare-your-data-for-ai-consumption.md)
-   [Prepare your data for AI consumption](prepare-your-data-for-ai-consumption.md)
-   [Generate synthetic data](generate-synthetic-data.md)
-   [Train a model by using your prepared data](train-the-model-by-using-your-prepared-data.md)
-   [Improve model accuracy with inference-time scaling](improve-model-accuracy.md)
-   [Deploying models on the model serving platform](../deploy/deploying-models-on-the-model-serving-platform.md)
