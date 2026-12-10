---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Publish trained models for team discovery {#publish-trained-models-for-team-discovery}

Register trained models in a model registry with metadata, source locations, and descriptions to make them discoverable and traceable by other users.

After training or fine-tuning a model, the work is only useful if others can find it, understand what it does, and know where the artifacts are stored. Without a central registry, models that you train or fine-tune might be isolated in individual storage locations. This isolation makes if difficult for you to share your models with other users and to discover available models, compare versions, or trace a deployed model back to its source.

OpenShift AI model registries provide a structured way to publish models, helping you with the following tasks:

Make models discoverable
:   Register models with descriptive names, labels, and descriptions so team members and downstream consumers can browse, search, and identify the right model for their use case.

Track model lineage and versions
:   Record each iteration of a model with its format, source location, and version metadata. You can trace any deployed model back to its training artifacts and understand how it has evolved.

Enrich models with context
:   Add custom properties such as license information, training parameters, or performance benchmarks. Other uses have the context that they need to evaluate the model for their use case.

OpenShift AI provides a model registry interface in the dashboard where you can publish and manage models. With the OpenShift AI, you can complete the following tasks:

-   Choose a registered model that aligns with your use case.
-   Register a model with its name, description, and source format.
-   Specify a model’s storage location — either object storage coordinates or a public OCI URI.
-   Track each model training iteration as a separate version. The versions provide a history that you and other users can browse and compare when selecting a model for deployment.
-   Add labels and custom properties to the registry to keep it accurate and useful as your model portfolio grows.
