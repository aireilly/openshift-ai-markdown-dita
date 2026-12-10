---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage connection types {#managing-connection-types}

In Red Hat OpenShift AI, a connection comprises environment variables along with their respective values. Data scientists can add connections to project resources, such as workbenches and model servers.

When a data scientist creates a connection, they start by selecting a connection type. Connection types are templates that include customizable fields and optional default values. Starting with a connection type decreases the time required by a user to add connections to data sources and sinks. OpenShift AI includes pre-installed connection types for S3-compatible object storage databases and URI-based repositories.

As an OpenShift AI administrator, you can manage connection types for users in your organization as follows:

-   View connection types and preview user connection forms
-   Create a connection type
-   Duplicate an existing connection type
-   Edit a connection type
-   Delete a custom connection type
-   Enable or disable a connection type in a project, to control whether it is available as an option to users when they create a connection
