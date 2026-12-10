---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OGX {#GUID-59cc010c-4710-4b52-ab2a-dffba612b4ee}

OGX in Red Hat OpenShift AI 3.6 includes the following developer preview features.

OGX architecture &amp; API entry point update using Praxis \(Technology Preview\)
:   In Red Hat OpenShift AI 3.6, Praxis is introduced as a Developer Preview architecture where Praxis acts as the primary application entrypoint for `/v1/responses` and `/v1/conversations`, while OGX operates as a cluster-internal backend managing Files, Vector Stores, and RAG resources. For existing deployments, migrating Responses and Conversations is an opt-in process via `spec.praxisMode.migrationJob` that requires separate PostgreSQL databases and a manual operational write freeze prior to cutover. For more information
