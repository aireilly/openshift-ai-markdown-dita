---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure PostgreSQL for OGX {#using-postgresql-in-ogx}

PostgreSQL is a dependency for OGX deployments in OpenShift AI, where it serves as the mandatory metadata storage backend for supported vector storage configurations. Additionally, you can configure PostgreSQL as a remote vector database provider by enabling the pgvector extension.

Depending on your deployment requirements, these roles can be fulfilled by the same PostgreSQL instance or separate instances. For example, you might use a single instance for development and testing environments, and separate instances for production deployments that require independent scaling or isolation.

!!! important
    The procedures provide basic configuration suitable for development and testing. Production deployments require additional planning, including the following considerations:

    -   High availability and replication
    -   Backup and disaster recovery
    -   Security hardening and encryption
    -   Performance tuning and monitoring
