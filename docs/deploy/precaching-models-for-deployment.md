---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Precache models for faster deployment {#precaching-models-for-deployment_rhoai-user}

You can precache large language models on local node storage so that `InferenceService` pods start from locally stored copies instead of downloading from remote storage on every pod startup.

!!! note
    Before you can cache models, a cluster administrator must enable model caching and configure node groups and storage. For more information, see *Enable model caching*.

## Additional resources

-   [Enable model caching](enabling-model-caching.md)
