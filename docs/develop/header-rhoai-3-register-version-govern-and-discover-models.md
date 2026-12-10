---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Register, version, govern, and discover models {#header-rhoai-3-register-version-govern-and-discover-models}

Register, version, govern, and discover models by using the model catalog and model registries.

The model catalog provides a curated library where data scientists and AI engineers can discover and evaluate the available generative AI \(gen AI\) models to find the best fit for their use cases.

A model registry acts as a central repository for administrators, data scientists, and AI engineers to register, version, and manage the lifecycle of AI models before configuring them for deployment. A model registry is a key component for AI model governance.

## Model catalog {#_model_catalog .section}

Data scientists and AI engineers can use the model catalog to discover and evaluate the gen AI models that are available and ready for their organization to register, deploy, and customize.

The model catalog provides models from different providers that you can search, discover, and evaluate before you register models in a model registry and deploy them to a model serving runtime. Third-party gen AI models are benchmarked by Red Hat for performance and quality by using open-source evaluation datasets. Red Hat AI models also include pre-computed safety and security evaluation results covering risk vectors such as prompt injection, jailbreak resistance, and harmful content generation. You can compare performance metrics for specific hardware configurations and evaluate a model’s security posture to determine the most suitable option for deployment.

OpenShift AI provides a default model catalog that includes models from different source providers. OpenShift AI administrators can manage and govern model catalog sources to control which models are available to data scientists and AI engineers.

Data scientists and AI engineers can discover and evaluate models in the catalog before registering and deploying them.

## Model registry {#_model_registry .section}

A model registry is an important component in the lifecycle of an artificial intelligence/machine learning \(AI/ML\) model, and is a vital part of any machine learning operations \(MLOps\) platform or workflow. A model registry acts as a central repository, storing metadata related to machine learning models from development to deployment. This metadata ranges from high-level information like the deployment environment and project, to specific details like training hyperparameters, performance metrics, and deployment events.

A model registry acts as a bridge between model experimentation and serving, offering a secure, collaborative metadata store interface for stakeholders in the ML lifecycle. Model registries provide a structured and organized way to store, share, version, deploy, and track models.

OpenShift AI administrators can create model registries in OpenShift AI and grant model registry access to data scientists and AI engineers.

Data scientists and AI engineers with access to a model registry can use it to store, share, version, deploy, and track models.
