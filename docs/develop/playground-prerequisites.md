---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Playground prerequisites {#playground-prerequisites}

Before you can configure and use the gen AI playground feature, you must meet prerequisites at both the cluster and user levels.

Before a user can configure a playground instance, a cluster administrator must complete the following setup tasks:

-   Ensure that OpenShift AI is installed on an OpenShift cluster running version 4.19 or later.
-   Set the value of the `spec.dashboardConfig.genAiStudio` dashboard configuration option to `true`.
-   If using OpenShift AI groups, add users to the `rhods-users` and `rhods-admins` OpenShift group.
-   Ensure that the OGX Operator is enabled on the OpenShift cluster by setting its `managementState` field to `Managed` in the `DataScienceCluster` custom resource \(CR\) of the OpenShift AI Operator.
-   Configure the Model Context Protocol \(MCP\) servers to test models with external tools.

After the cluster administrator completes the setup, you must complete the following tasks before you can configure your playground instance:

-   You are logged in to OpenShift AI.
-   If you are using OpenShift AI groups, you are a member of the appropriate user or admin group.
-   Create a project. The playground instance is tied to a project context.
-   Add a connection to your project.
-   Deploy a model in your project and make it available as an AI asset endpoint.

After you complete these tasks, the project is ready for you to configure your playground instance.

## Additional resources

-   [Dashboard configuration options](../configure/ref-dashboard-configuration-options.md)
-   [Activate the OGX Operator](activating-the-ogx-operator.md)
-   [Configure Model Context Protocol \(MCP\) servers](configuring-mcp-servers.md)
-   [Create a project](creating-a-project.md)
-   [Add a connection to your project](adding-a-connection-to-your-project.md)
-   [Deploy models by using the wizard UI](../deploy/deploying-models-on-the-model-serving-platform.md)
