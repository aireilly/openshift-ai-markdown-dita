---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Promote cross-project model reuse and collaboration {#promote-cross-project-model-reuse-and-collaboration}

Discover, reuse, and register models to gain the benefits of shared model training and validation.

If you build a model completely independently, you might not know that a tested, production-ready version already exists in another project. With cross-project visibility, you can avoid duplicate training effort, deploy consistent model versions, and gain the benefits of shared validation and learning.

OpenShift AI model registries support cross-project sharing through permissions and discovery, helping you with the following tasks:

Avoid duplicated work and inconsistent models
:   Make your models visible to other users through a common registry. Users can discover and reuse validated versions instead of training equivalent models independently.

Share selectively while maintaining governance
:   Control which users, groups, and projects can access each registry. You can broaden model visibility without opening access beyond what your organization’s governance policies allow.

OpenShift AI uses model registry permissions and the registry browsing interface to allow model reuse:

-   Grant project-level access to a registry. All service accounts in that project can discover, register, and deploy models from the shared registry.
-   Restrict access by adding specific users or OpenShift groups to a registry’s permissions.
-   Expand access by making a registry visible to all authenticated users on an OpenShift cluster.
-   Browse and search across registries by model name, description, labels, or owner.
