---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Resources created when you create a playground {#resources-created-when-you-create-a-playground}

When you create a Gen AI Studio playground, OpenShift AI creates a set of Kubernetes resources to run the pgvector-enabled PostgreSQL instance for RAG. You can use the resource names and labels described here for troubleshooting or capacity planning.

!!! important
    The default auto-provisioned pgvector vector store for Gen AI Studio playground RAG is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

!!! important
    The auto-provisioned pgvector instance is intended for development and experimentation only. For production workloads, provide your own PostgreSQL instance. For more information, see [Configure a custom PostgreSQL instance for playground RAG](configuring-a-custom-postgresql-instance-for-playground-rag.md).

OpenShift AI manages the lifecycle of the following resources. All auto-provisioned resources use the naming prefix `genai-pgvector-` and carry the managed label `gen-ai.opendatahub.io/pgvector`. These resources are managed directly by the Gen AI Studio service, not by a Kubernetes operator. If a resource is manually deleted or modified, you must delete and recreate the playground to restore it.

!!! note
    Confirm the exact resource names with your environment before scripting against them.

**Auto-provisioned pgvector resources**

<table>
<thead>
<tr><th>Resource type</th><th>Name</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Secret</p></td><td><p><code>genai-pgvector-credentials</code></p></td><td><p>Stores the auto-generated PostgreSQL connection credentials, including the database name, user, password, and host. No user input is required.</p></td></tr>
<tr><td><p>ConfigMap</p></td><td><p><code>genai-pgvector-init</code></p></td><td><p>Contains initialization scripts for the PostgreSQL instance, such as enabling the pgvector extension.</p></td></tr>
<tr><td><p>PersistentVolumeClaim</p></td><td><p><code>genai-pgvector-storage</code></p></td><td><p>Provides 5 GiB of persistent storage for vector data. Document embeddings survive pod restarts.</p></td></tr>
<tr><td><p>Deployment</p></td><td><p><code>genai-pgvector</code></p></td><td><p>Runs the PostgreSQL 16 pod with the pgvector extension using the <code>registry.redhat.io/rhel9/postgresql-16</code> container image.</p></td></tr>
<tr><td><p>Service</p></td><td><p><code>genai-pgvector</code></p></td><td><p>Exposes the PostgreSQL pod on port 5432 within the namespace.</p></td></tr>
<tr><td><p>NetworkPolicy</p></td><td><p><code>genai-pgvector</code></p></td><td><p>Restricts network access to the PostgreSQL pod to traffic originating within the same namespace.</p></td></tr>
</tbody>
</table>

The auto-provisioned pgvector resources follow this lifecycle:

Creation
:   OpenShift AI creates all resources when you create a playground. Credential values are auto-generated.

Preservation on model change
:   When you reconfigure a playground and change the model, the pgvector instance and all uploaded document embeddings are preserved. You do not need to re-upload documents after changing models.

Deletion on playground delete
:   When you delete a playground, all auto-provisioned pgvector resources are removed, including the Deployment, PVC, Service, NetworkPolicy, ConfigMap, and credentials Secret. Externally configured PostgreSQL instances that you provided are not affected.

## Additional resources

-   [Choosing a knowledge source for playground RAG](choosing-a-knowledge-source-for-playground-rag.md)
-   [Configure a custom PostgreSQL instance for playground RAG](configuring-a-custom-postgresql-instance-for-playground-rag.md)
