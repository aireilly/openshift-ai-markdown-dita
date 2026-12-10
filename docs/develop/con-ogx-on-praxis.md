---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Using Praxis in your OGX deployment {#GUID-7e73b943-1c92-424d-a41d-7f603915ba6a}

Use Praxis as the entry point for Responses and Conversations APIs and execute the agentic tool loop against your inference backend, while OGX manages Files, Vector Stores, and RAG resources. Using Praxis in your OGX deployment is a Developer Preview only feature.

You can deploy Praxis alongside OGX to separate agentic API routing from cluster-internal RAG resource management as a Developer preview.

!!! important
    Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to functionality in advance of possible inclusion in a Red Hat product offering. Customers can use these features to test functionality and provide feedback during the development process. Developer Preview features might not have any documentation, are subject to change or removal at any time, and have received limited testing. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

Praxis API tiers include the following endpoints and support levels:

-   **Agentic API** - Responses \(`/v1/responses`\): Developer Preview. Requests are routed through and served by Praxis; state is Praxis-owned, and the corresponding OGX API is disabled.

-   **Agentic API**- Conversations \(`/v1/conversations`\): Developer Preview. Requests are routed through and served by Praxis; state is Praxis-owned, and the corresponding OGX API is disabled.

-   **RAG resource APIs** \(Files, Vector Stores, Vector Store Files, Indexing, and Search\): Consistent with RHOAI 3.5 leveling. Resources remain OGX-owned, and the standalone Praxis integration provides access to these capabilities through OGX.


**Upgrade existing OGX deployments:** Separate from new installations, migrating existing Responses and Conversations state is opt-in via `spec.praxisMode.migrationJob` and requires separate OGX and Praxis PostgreSQL databases as well as a manual write freeze on active writers \(Files, Vector Stores, and RAG resources remain OGX-owned and are not migrated\). Before cutover, verify migration logs and `PraxisCutoverReady`, which confirms command success rather than a full inventory comparison. Review ABAC policies beforehand, as post-cutover rollback neither restores flattened ABAC policies nor copies new Praxis writes back to OGX.

## Additional resources

-   [Developer Preview support scope](https://access.redhat.com/support/offerings/devpreview)
