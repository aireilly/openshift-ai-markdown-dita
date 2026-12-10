---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Control model discoverability and organization visibility {#control-model-discoverability-and-organization-visibility}

You can govern which models your team can browse and deploy. You can manage catalog sources and configure model visibility settings to match your organization’s compliance and security policies.

When multiple users or teams share an AI platform, as an administrator, you must control which models are available for discovery and deployment. Without governance controls, users might access models that have not been validated for production use, do not meet compliance requirements, or that pose risks related to intellectual property or data provenance. Unrestricted access can also result in the catalog being cluttered with irrelevant options. This clutter can make it harder for users to find the right model for their use case.

OpenShift AI provides catalog management and visibility controls, helping you with the following tasks:

Enforce organizational policies
:   Restrict the model catalog to only those models that meet your governance, compliance, and security requirements, so that users work with approved models by default.

Curate a focused catalog
:   Add catalog sources from trusted providers, remove unwanted sources, and filter specific models by name or pattern. A focused catalog helps users can find relevant models without sorting through unvetted options.

Maintain control without disrupting workflows
:   Enable or disable catalog sources without losing their configuration. You can respond to new requirements without rebuilding your catalog setup.

OpenShift AI provides model catalog settings in the dashboard and as OpenShift configuration options. You can manage catalog sources and control model visibility, as described in the following examples:

-   Add catalog sources from Hugging Face organizations or from YAML files that define custom model metadata.
-   Configure model visibility by using include and exclude patterns to control which models appear in the catalog.
-   Preview filtered results before enabling a catalog source to verify that visibility settings match your governance requirements.
-   Enable or disable catalog sources to make models available or remove them from the catalog without deleting the source configuration.
-   Configure catalog sources directly through OpenShift ConfigMaps for environments where you manage configuration as code.
