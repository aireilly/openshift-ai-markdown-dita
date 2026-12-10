---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare a project for AutoRAG {#prepare-autorag-project}

Prepare project access, a pipeline server, and connection details so that you can create an AutoRAG optimization run with your documents and models.

## Prerequisites

-   You can access the OpenShift AI dashboard and have permission to create resources in a project.
-   Your administrator has made AutoRAG and AI Pipelines available. See [Dashboard configuration options](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/managing_resources/customizing-the-dashboard#ref-dashboard-configuration-options_dashboard).

## Procedure

1.  Create or select a project in which you have editor access.

2.  Configure a pipeline server in the project, or ask the project administrator to configure one. See [Configure a pipeline server](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/managing-ai-pipelines_ai-pipelines#configuring-a-pipeline-server_ai-pipelines).

    AutoRAG requires managed pipelines. They are enabled by default unless an administrator sets `spec.apiServer.managedPipelines.enabled` to `false` in the project’s `DataSciencePipelinesApplication` resource. If the project has opted out, ask its administrator to enable managed pipelines.

3.  Add or select an S3-compatible object storage connection for your documents and evaluation JSON. Its credentials must permit reading the selected objects and, for dashboard uploads, writing to the bucket. See [Add a connection to your project](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_on_projects/using-connections_projects#adding-a-connection-to-your-project_projects).

4.  Obtain the MaaS base URL and API key from your model service owner. Confirm that you can access at least one foundation model and one embedding model suitable for your data.

    Use the complete OpenAI-compatible base URL supplied by the service owner, including its API path. You can add the MaaS connection while creating the optimization run.

    The MaaS endpoint must be reachable from the dashboard and pipeline workloads with a certificate they trust. If the endpoint uses the cluster’s ingress router CA, see [Configure AutoRAG managed pipelines for MaaS self-signed certificates](configure-autorag-maas-self-signed-certificate.md).

5.  Obtain the connection details for one supported vector database:

    -   For Milvus, obtain the URI, authentication token when required, and CA certificate when required by the connection.
    -   For PGVector, obtain the PostgreSQL host, port, database, username, password, and CA certificate when required by the connection. The database must have the pgvector extension available.

        For PGVector, use the DNS hostname supplied by your database administrator. The connection form does not accept a literal IP address. You can add the database connection during run configuration.


## Verification

-   You can open **Gen AI studio** → **AutoRAG** and select the project.
-   The project’s pipeline server is available, and you have the connection details needed to create a run.

## Next steps

-   [Prepare documents for AutoRAG](prepare-autorag-documents.md)

## Additional resources

-   [Create an AutoRAG optimization run](creating-autorag-optimization-run.md)
