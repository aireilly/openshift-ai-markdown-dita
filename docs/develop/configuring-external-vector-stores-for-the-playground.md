---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure external vector stores for the playground {#configuring-external-vector-stores-for-the-playground}

As an administrator, you can make external vector stores available to users in the Gen AI Studio playground. Users can then select these vector stores as knowledge sources for RAG instead of uploading files.

## Prerequisites

-   You have installed and enabled the OGX Operator in OpenShift AI.
-   You have one or more deployed vector databases with data already ingested. Supported databases are PostgreSQL with pgvector, Qdrant, and Milvus.
-   You have the connection details for each vector database, including the hostname, port, and credentials.
-   You know the embedding model and embedding dimension used to create the vector data in each store.
-   You have permissions to create ConfigMaps and Secrets in the target project namespace.

## About this task

!!! important
    External vector stores for RAG in the Gen AI Studio playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  In the OpenShift web console, switch to the **Administrator** perspective and select the project namespace where the playground is configured.

2.  Create a Secret for each vector database that requires authentication.

    1.  Click **Workloads** → **Secrets**.

    2.  Click **Create** → **From YAML**.

    3.  Paste the following YAML, update the placeholder values, and then click **Create**.

        **Example Secret for a pgvector-enabled PostgreSQL database**

        ```yaml
        apiVersion: v1
        kind: Secret
        metadata:
          name: <my_vector_store_credentials>
        type: Opaque
        stringData:
          password: <my_database_password>
        ```

        -   `<my_vector_store_credentials>` specifies a name for the Secret. Use this name in the ConfigMap `secretRefs` field.
        -   `<my_database_password>` specifies the password for the vector database.

            Repeat this step for each vector database that requires credentials.

3.  Create the `gen-ai-aa-vector-stores` ConfigMap.

    1.  Click **Workloads** → **ConfigMaps**.

    2.  Click **Create ConfigMap**.

    3.  Paste the following YAML, update the placeholder values, and then click **Create**.

        **Example ConfigMap for external vector stores**

        ```yaml
        apiVersion: v1
        kind: ConfigMap
        metadata:
          name: gen-ai-aa-vector-stores
        data:
          config.yaml: |
            providers:
              vector_io:
                - provider_id: <my_provider_id>
                  provider_type: <my_provider_type>
                  config:
                    host: <my_database_host>
                    port: <my_database_port>
                    db: <my_database_name>
                    user: <my_database_user>
                    custom_gen_ai:
                      credentials:
                        secretRefs:
                          - name: <my_vector_store_credentials>
                            key: password
        
            registered_resources:
              vector_stores:
                - provider_id: <my_provider_id>
                  vector_store_id: <my_vector_store_id>
                  embedding_model: <my_embedding_model>
                  embedding_dimension: <my_embedding_dimension>
                  vector_store_name: "<my_display_name>"
                  metadata:
                    description: "<my_vector_store_description>"
        ```

        -   `<my_provider_id>` specifies a unique identifier for this vector database provider, such as `pgvector-prod` or `qdrant-docs`.
        -   `<my_provider_type>` specifies the provider type. Supported values are `remote::pgvector`, `remote::qdrant`, and `remote::milvus`.
        -   `<my_database_host>` specifies the hostname or service name of the vector database.
        -   `<my_database_port>` specifies the port number for the vector database.
        -   `<my_database_name>` specifies the database name. Applicable to `remote::pgvector` providers.
        -   `<my_database_user>` specifies the database user. Applicable to `remote::pgvector` providers.
        -   `<my_vector_store_credentials>` specifies the name of the Secret that contains the database credentials. Must match the Secret you created in the previous step.
        -   `<my_vector_store_id>` specifies a unique identifier for the vector store collection, such as `vs_product-embeddings`.
        -   `<my_embedding_model>` specifies the embedding model used to create the vector data, such as `ibm-granite/granite-embedding-125m-english`.
        -   `<my_embedding_dimension>` specifies the dimension of the embedding vectors, such as `768`. This value must match the dimension used when the data was ingested.
        -   `<my_display_name>` specifies the vector store name that users will see in Gen AI Studio. For example, in AI Asset Endpoints, playground.
        -   `<my_vector_store_description>` specifies an optional description of the vector store.

            To add multiple vector stores, add entries to both the `providers.vector_io` list and the `registered_resources.vector_stores` list.

4.  Enable the external vector stores feature in the OpenShift AI dashboard configuration.

    Run the following command to set the `externalVectorStores` feature flag to `true` in the `OdhDashboardConfig` custom resource:

    ```terminal
    $ oc patch OdhDashboardConfig odh-dashboard-config -n redhat-ods-applications --type=merge -p '{"spec":{"dashboardConfig":{"externalVectorStores":true}}}'
    ```


## Verification

-   In the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.
-   In the settings panel, click the **Knowledge** tab.
-   Enable the **RAG** toggle.
-   Select **Use an existing vector store**. The vector stores you configured appear in the list.

## Additional resources

-   [Choosing a knowledge source for playground RAG](choosing-a-knowledge-source-for-playground-rag.md)
-   [Use an external vector store for RAG in the playground](using-an-external-vector-store-for-rag-in-the-playground.md)
