---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Set up your development environment {#header-rhoai-3-set-up-your-development-environment}

Starting a new AI/ML project requires assembling several pieces: a project to organize your work, persistent storage for your data and notebooks, connections to external services, and a workbench with the right IDE and libraries.

Without a structured approach, these setup steps can be time-consuming and error-prone, delaying the start of productive work. OpenShift AI brings these elements together in one platform, and provides the following benefits:

Organized project structure
:   Projects group your workbenches, data, and models in a dedicated namespace, keeping your work separate from other teams.

Persistent development environment
:   Cluster storage retains your notebooks, data, and artifacts across workbench restarts.

Connected tools
:   Data connections give your workbench direct access to object storage, databases, and model registries without manual configuration in each session.

## How to set up your OpenShift AI development environment {#_how_to_set_up_your_openshift_ai_development_environment .section}

To set up your development environment, complete the following steps:

1.  Log in to OpenShift AI and verify that required components are installed.
2.  Create a project to organize your workbenches, storage, and models.
3.  Add cluster storage and connections to external services such as object storage or databases.
4.  Set up a workbench by selecting an IDE image through the dashboard or the API.
5.  Configure your environment with Python packages, environment variables, and IDE extensions.
6.  Connect to S3-compatible object storage if your data lives in an external object store.
