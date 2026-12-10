---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Choosing a knowledge source for playground RAG {#choosing-a-knowledge-source-for-playground-rag}

You can provide knowledge sources to the Gen AI Studio playground to enhance model responses with information from your own documents and data. OpenShift AI supports two approaches for supplying knowledge to RAG workflows in the playground: uploading files directly and selecting an admin-configured external vector store.

!!! important
    Knowledge sources for RAG in the Gen AI Studio playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

By default, you upload documents directly through the **Knowledge** tab. OpenShift AI automatically provisions a pgvector-enabled PostgreSQL instance when you create the playground. No database setup is required.

For production workloads, shared access across teams, or integration with existing database infrastructure, an administrator can configure external vector stores that appear in the playground **Knowledge** tab.

External vector stores offer the following advantages over the auto-provisioned default:

-   Persistent storage managed by your organization’s database infrastructure
-   Shared access to the same vector data across multiple users and applications
-   Scale beyond the 5 GiB limit of the auto-provisioned PVC
-   Integration with existing backup, replication, and high-availability configurations

When an administrator configures external vector stores, you can select them from the **Knowledge** tab instead of uploading files.

The following external vector store databases are supported:

-   PostgreSQL with pgvector
-   Qdrant
-   Milvus

Consult your administrator for the specific database versions and connectivity requirements that are validated for your OpenShift AI environment.

To use external vector stores, an administrator configures them in your project namespace.

The following table summarizes when to use each approach:

**Knowledge source comparison**

<table>
<thead>
<tr><th>Consideration</th><th>File upload (default)</th><th>External vector store</th></tr>
</thead>
<tbody>
<tr><td><p>Setup required</p></td><td><p>None</p></td><td><p>Administrator creates ConfigMap and Secrets</p></td></tr>
<tr><td><p>Intended use</p></td><td><p>Development and experimentation</p></td><td><p>Production, shared workloads, advanced deployments</p></td></tr>
<tr><td><p>Storage scope</p></td><td><p>Per-playground, 5 GiB PVC</p></td><td><p>Managed by your database infrastructure</p></td></tr>
<tr><td><p>Data sharing</p></td><td><p>Single playground</p></td><td><p>Multiple users and applications</p></td></tr>
</tbody>
</table>

!!! important
    The auto-provisioned pgvector instance is intended for development and experimentation only. For production workloads, provide your own PostgreSQL instance or use an administrator-configured external vector store.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Test your model with retrieval augmented generation \(RAG\)](testing-your-model-with-rag.md)
-   [Configure external vector stores for the playground](configuring-external-vector-stores-for-the-playground.md)
-   [Use an external vector store for RAG in the playground](using-an-external-vector-store-for-rag-in-the-playground.md)
