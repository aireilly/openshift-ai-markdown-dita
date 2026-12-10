---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the pgvector remote provider in OGX {#configuring-the-pgvector-remote-provider-in-ogx}

To use PostgreSQL with the pgvector extension as a remote vector store for retrieval-augmented generation \(RAG\) workflows, enable pgvector in your existing `OGXServer` custom resource and provide the PostgreSQL connection details as environment variables.

## Prerequisites

-   You have installed and enabled the OGX Operator in OpenShift AI.
-   You have a PostgreSQL database with the pgvector extension enabled. OGX uses PostgreSQL for two purposes: metadata storage and the optional pgvector remote vector store. You can use a single PostgreSQL instance for both roles or deploy separate instances.
-   You have the PostgreSQL connection details, including the host name, port number, database name, user name, and password.
-   You have permissions to create Secrets and edit custom resources in your project.

## About this task

!!! note
    The vector-store embedding model must be present as a static entry in the OGX ConfigMap of the `OGXServer` custom resource. Changing the embedding model restarts the OGX pod.

## Procedure

1.  In the OpenShift web console, switch to the **Administrator** perspective.

2.  Create a Secret that stores the PostgreSQL connection details.

    1.  Ensure that the correct project is selected.
    2.  Click **Workloads** → **Secrets**.
    3.  Click **Create** → **From YAML**.
    4.  Paste the following YAML, update the placeholder values, and then click **Create**.

        Example `Secret` for pgvector connection details:

        ```yaml
        apiVersion: v1
        kind: Secret
        metadata:
          name: pgvector-connection
        type: Opaque
        stringData:
          PGVECTOR_HOST: "<pgvector-hostname>"
          PGVECTOR_PORT: "<pgvector-port>"
          PGVECTOR_DB: "<database-name>"
          PGVECTOR_USER: "<database-username>"
          PGVECTOR_PASSWORD: "<database-password>"
        ```

        !!! important
            The pgvector provider is not enabled automatically.

            You must explicitly enable pgvector and supply its connection details through environment variables in your `OGXServer`.

            In OpenShift AI, the pgvector provider is enabled when the `ENABLE_PGVECTOR` environment variable is set.

3.  Update your `OGXServer` custom resource to enable pgvector and reference the Secret.

    1.  Select the **OGX Operator**.
    2.  Click the **OGXServer** tab.
    3.  Select your `OGXServer` resource.
    4.  Click **YAML**.
    5.  Update the resource to include the following fields, and then click **Save**.

        Before you enable pgvector, deploy a OGX server and configure the PostgreSQL metadata store.

        Then update your existing `OGXServer` to add the pgvector configuration shown in the following example. The example shows only the additional environment variables required to enable the pgvector provider.

        Example `OGXServer` configuration for pgvector:

        ```yaml
        apiVersion: ogx.io/v1beta1
        kind: OGXServer
        metadata:
          name: ogx
        spec:
          distribution:
            name: rh-dev
          workload:
            overrides:
              env:
                - name: ENABLE_PGVECTOR
                  value: "true"
                - name: PGVECTOR_HOST
                  valueFrom:
                    secretKeyRef:
                      name: pgvector-connection
                      key: PGVECTOR_HOST
                - name: PGVECTOR_PORT
                  valueFrom:
                    secretKeyRef:
                      name: pgvector-connection
                      key: PGVECTOR_PORT
                - name: PGVECTOR_DB
                  valueFrom:
                    secretKeyRef:
                      name: pgvector-connection
                      key: PGVECTOR_DB
                - name: PGVECTOR_USER
                  valueFrom:
                    secretKeyRef:
                      name: pgvector-connection
                      key: PGVECTOR_USER
                - name: PGVECTOR_PASSWORD
                  valueFrom:
                    secretKeyRef:
                      name: pgvector-connection
                      key: PGVECTOR_PASSWORD
        ```


## Verification

1.  Click **Workloads** → **Pods**.
2.  Confirm that the OGX pod restarts and reaches the **Running** state.
3.  Open the pod logs and confirm that the server starts successfully and initializes the pgvector provider without errors.
