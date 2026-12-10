---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure secure, team-based governance boundaries {#configure-secure-team-based-governance-boundaries}

Set up model registries with role-based access control to partition model governance by team or group. Each group can register, version, and promote models within defined boundaries.

If your organization has multiple teams that develop and deploy models, a single shared model repository creates governance challenges. Without clear boundaries, any user can modify or deploy another team’s models, making it difficult to enforce accountability, track ownership, or meet compliance requirements for sensitive workloads.

OpenShift AI uses model registries as governance boundaries, helping you with the following tasks:

Isolate model ownership by team
:   Create separate model registries for different user groups or projects. Each team manages its own models independently without interfering with other teams' work.

Control access through RBAC
:   Assign users, groups, and service accounts to specific registries by using OpenShift role-based access control. Only authorized team members can register, view, and promote models within each registry.

Maintain flexibility as teams evolve
:   Edit registry configurations, adjust permissions, and add or remove registries as organizational needs change. You can edit registry configurations without disrupting existing team workflows.

OpenShift AI provides model registry management in the dashboard, backed by OpenShift RBAC. As an administrator, you can define governance boundaries and control access as described in these examples:

-   Enable the model registry component in your OpenShift AI deployment to activate registry management.
-   Create model registries for individual teams or projects, each backed by a dedicated database for data isolation.
-   Configure permissions for each registry by assigning OpenShift users, groups, and project service accounts, controlling who can register, view, and promote models.
-   Edit registry details or adjust access as team structures and governance requirements change.
-   Delete registries that are no longer needed to keep the environment clean and manageable.
