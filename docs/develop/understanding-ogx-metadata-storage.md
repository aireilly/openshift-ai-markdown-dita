---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OGX metadata storage {#understanding-ogx-metadata-storage}

In OpenShift AI, OGX requires PostgreSQL as a metadata storage backend to persist state and configuration data across multiple components. Metadata storage provides durable persistence for vector stores, file management, agent state, conversation history, and other OGX services.

PostgreSQL is required as a metadata storage backend for all OpenShift AI deployments.

## Role of metadata storage in OGX {#_role_of_metadata_storage_in_ogx .section}

OGX components require persistent storage beyond in-memory data structures. Without metadata storage, component state would be lost on pod restarts or application failures.

OGX uses metadata storage to persist:

-   Vector store metadata, such as collection identifiers and document mappings.
-   File metadata, including file locations, identifiers, and attributes.
-   Agent state and conversation history.
-   Data set configurations and batch processing state.
-   Model registry information and prompt templates.

This persistent storage allows OGX to maintain operational state across pod restarts, rescheduling, and application updates.

## PostgreSQL metadata storage backends {#_postgresql_metadata_storage_backends .section}

OGX uses PostgreSQL to store multiple categories of metadata, including vector store metadata, file records, agent state, conversation history, and configuration data. These data types have different storage characteristics but are managed automatically within a single PostgreSQL instance.

!!! important
    PostgreSQL version 14 or later is required for all OGX deployments, including development, testing, and production environments.

    If validation errors occur, confirm that the deployed OGX image version matches the configuration schema referenced by your `run.yaml`.

OGX does not provision or manage the PostgreSQL instance used for metadata storage. You must deploy and manage the PostgreSQL database and supply its connection details when deploying OGX.
