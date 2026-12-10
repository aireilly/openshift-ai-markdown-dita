---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Streamline production model deployment {#streamline-production-model-deployment}

Deploy approved model versions directly from the registry to the serving platform to move from governed artifact to live endpoint without manual re-configuration.

After you have registered, versioned, and approved a model version, the next step is getting it into production.

OpenShift AI connects the model registry to the serving platform, helping you with the following tasks:

Deploy a model version without re-specifying model details
:   Launch a model version directly from the registry. It carries the artifact location and connection data forward so that you do not have to re-enter storage paths or credentials manually.

Maintain traceability from registry to endpoint
:   Track which governed, approved model version is behind each live endpoint. You can audit production deployments back to their registry record at any time.

Adjust deployment configuration after launch
:   Edit serving properties, such as replicas, server size, and authentication. As production requirements change, you do not need to redeploy from scratch.

OpenShift AI provides a deployment path directly from the model registry to the model serving platform, with connection auto-matching and an autofilled deployment wizard. You can use OpenShift AI to complete the following tasks:

-   Select a model version in the registry and initiate deployment to a target project. OpenShift AI automatically scans for connections that match the model’s registration data.
-   Walk through the deployment wizard. It provides autofilled artifact location and connection details. You can configure serving options such as framework, replicas, server size, and routes.
-   Track active deployments from the model version’s page in the registry. The registry maintains a visible link between the governed artifact and its live endpoint.
-   Edit deployment properties after model deployment. As production traffic patterns and security requirements evolve, you can adjust replicas, server size, external routes, or token authentication.
