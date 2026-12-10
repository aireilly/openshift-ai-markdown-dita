---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Track iterations and analyze model performance over time {#track-iterations-and-analyze-model-performance-over-time}

Track each iteration of a registered model with version-specific metadata to maintain a clear history of changes. You can also compare versions when you select a model for deployment.

As models evolve through retraining, hyperparameter tuning, and data updates, you need to know what changed between versions, which version is currently deployed, and which version to promote next. Without structured version tracking, this history is scattered across storage buckets, experiment logs, and individual team members' knowledge, making it difficult to reproduce results or make informed promotion decisions.

OpenShift AI model registries provide version-level tracking, helping you with the following tasks:

Maintain a complete version history
:   Record each iteration as a distinct version under its parent model. This recording contributes to a chronological view of how the model has evolved. You can use it to trace any deployed version back to its source.

Compare and select versions with confidence
:   Browse, search, and filter versions by name, labels, or author. You can then identify the right version to deploy or investigate when troubleshooting a production issue.

Keep version context current
:   Update version metadata as you learn more about a model’s behavior in testing or production. By keeping the registry up-to-date, it remains an accurate and useful reference.

OpenShift AI provides version management within the model registry, where each version captures its own artifact location, format, and metadata independently of the parent model. You can use OpenShift AI for the following tasks:

-   Register a new version each time you retrain or fine-tune a model. By specifying the updated artifact location and model format, the registry points to the correct files.
-   Search and filter the version list by name, description, labels, or author to locate specific iterations across a model’s history.
-   View deployment information for each version directly from the registry. You can see which versions are actively serving and review their performance metrics.
-   Register a model version that requires a copy to an OCI registry. You can monitor model transfer jobs to track the progress of background artifact storage.
