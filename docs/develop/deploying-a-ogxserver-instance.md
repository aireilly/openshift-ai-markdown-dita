---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy an OGXServer instance {#deploying-a-ogx-instance}

You can deploy OGX with retrieval-augmented generation \(RAG\) by pairing it with a vLLM-served Llama 3.2 model. This module provides the following deployment examples of the OGXServer custom resource \(CR\):

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have enabled GPU support in OpenShift AI. This includes installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enabling NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
-   You have cluster administrator privileges for your OpenShift cluster.
-   You are logged in to Red Hat OpenShift AI.
-   You have activated the OGX Operator in OpenShift AI.
-   You have deployed an inference model with vLLM \(for example, **llama-3.2-3b-instruct**\) and selected **Make deployed models available through an external route** and **Require token authentication** during model deployment. In addition, in **Add custom runtime arguments**, you have added **--enable-auto-tool-choice**.
-   You have the correct inference model identifier, for example, `llama-3-2-3b`.
-   You have the model endpoint URL ending with `/v1`, for example, [`https://llama-32-3b-instruct-predictor:8443/v1`](https://llama-32-3b-instruct-predictor:8443/v1).
-   You have the API token required to access the model endpoint.
-   You have installed the PostgreSQL Operator version 14 or later and configured a PostgreSQL database for OGX metadata storage. For more information, see the documentation for "Deploying a OGX server".
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

-   **Example A:** Remote Milvus \(external service\)
-   **Example B:** Remote PostgreSQL with pgvector \(external service, remote embeddings\)

!!! note
    In a disconnected environment, if your cluster cannot pull images directly from public registries, first mirror the image to your local registry. For more information, see [Mirroring images for disconnected installation](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/mirroring-in-disconnected-environments#mirroring-images-disconnected-install) in the OpenShift documentation.

## Procedure

1.  Open a new terminal window and log in to your OpenShift cluster from the CLI:

    In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**. After you have logged in, click **Display token**. Copy the **Log in with this token** command and paste it in the OpenShift CLI \(`oc`\).

    ```
    $ oc login --token=<token> --server=<openshift_cluster_url>
    ```

2.  Create a secret that contains the inference model and the remote embeddings environment variables:

    ```terminal
    # Remote LLM
    export INFERENCE_MODEL="llama-3-2-3b"
    export VLLM_URL="https://llama-32-3b-instruct-predictor:8443/v1"
    export VLLM_TLS_VERIFY="false"   # Use "true" in production
    export VLLM_API_TOKEN="<token identifier>"
    export VLLM_MAX_TOKENS=16384
    
    # Remote embedding configuration
    export EMBEDDING_MODEL="nomic-embed-text-v1-5"
    export EMBEDDING_PROVIDER_MODEL_ID="nomic-embed-text-v1-5"
    export VLLM_EMBEDDING_URL="<embedding-endpoint>/v1"
    export VLLM_EMBEDDING_API_TOKEN="<embedding-token>"
    export VLLM_EMBEDDING_MAX_TOKENS=8192
    export VLLM_EMBEDDING_TLS_VERIFY="true"
    
    oc create secret generic ogx-secret -n <project-name> \
      --from-literal=INFERENCE_MODEL="$INFERENCE_MODEL" \
      --from-literal=VLLM_URL="$VLLM_URL" \
      --from-literal=VLLM_TLS_VERIFY="$VLLM_TLS_VERIFY" \
      --from-literal=VLLM_API_TOKEN="$VLLM_API_TOKEN" \
      --from-literal=VLLM_MAX_TOKENS="$VLLM_MAX_TOKENS" \
      --from-literal=EMBEDDING_MODEL="$EMBEDDING_MODEL" \
      --from-literal=EMBEDDING_PROVIDER_MODEL_ID="$EMBEDDING_PROVIDER_MODEL_ID" \
      --from-literal=VLLM_EMBEDDING_URL="$VLLM_EMBEDDING_URL" \
      --from-literal=VLLM_EMBEDDING_TLS_VERIFY="$VLLM_EMBEDDING_TLS_VERIFY" \
      --from-literal=VLLM_EMBEDDING_API_TOKEN="$VLLM_EMBEDDING_API_TOKEN" \
      --from-literal=VLLM_EMBEDDING_MAX_TOKENS="$VLLM_EMBEDDING_MAX_TOKENS"
    ```

3.  Choose **one** of the following deployment examples:

    !!! important
        In order to use OGX in a disconnected environment as well as enabling embeddings for deployments, you need to use the `remote::vllm` provider to set up a vLLM instance that uses a embedding model. For example, the `ibm-granite/granite-embedding-125m-english` model.

    **Example A: OGXServer with Remote Milvus**

    Use this example for production-grade or large datasets with an external Milvus service.

4.  Create the Milvus connection secret:

    ```terminal
    # Required: gRPC endpoint on port 19530
    export MILVUS_ENDPOINT="tcp://milvus-service:19530"
    export MILVUS_TOKEN="<milvus-root-or-user-token>"
    export MILVUS_CONSISTENCY_LEVEL="Bounded"   # Optional; choose per your deployment
    
    oc create secret generic milvus-secret \
      --from-literal=MILVUS_ENDPOINT="$MILVUS_ENDPOINT" \
      --from-literal=MILVUS_TOKEN="$MILVUS_TOKEN" \
      --from-literal=MILVUS_CONSISTENCY_LEVEL="$MILVUS_CONSISTENCY_LEVEL"
    ```

    !!! important
        Use the **gRPC port `19530`** for `MILVUS_ENDPOINT`. Ports such as `9091` are typically used for health checks and are not valid for client traffic.

5.  In the OpenShift web console, select **Administrator** → **Quick Create** \(![quick create icon](../images/quick-create-icon.png)\) → **Import YAML**, and create a CR similar to the following:

    ```yaml
    apiVersion: ogx.io/v1beta1
    kind: OGXServer
    metadata:
      name: ogx-upgrade-test
    spec:
      distribution:
        name: rh-dev
      workload:
        replicas: 1
        overrides:
          env:
            - name: VLLM_URL
              valueFrom:
                secretKeyRef:
                  key: VLLM_URL
                  name: ogx-secret
            - name: VLLM_TLS_VERIFY
              valueFrom:
                secretKeyRef:
                  key: VLLM_TLS_VERIFY
                  name: ogx-secret
            - name: VLLM_API_TOKEN
              valueFrom:
                secretKeyRef:
                  key: VLLM_API_TOKEN
                  name: ogx-secret
            - name: EMBEDDING_MODEL
              valueFrom:
                secretKeyRef:
                  key: EMBEDDING_MODEL
                  name: ogx-secret
            - name: VLLM_EMBEDDING_URL
              valueFrom:
                secretKeyRef:
                  key: VLLM_EMBEDDING_URL
                  name: ogx-secret
            - name: VLLM_EMBEDDING_API_TOKEN
              valueFrom:
                secretKeyRef:
                  key: VLLM_EMBEDDING_API_TOKEN
                  name: ogx-secret
            - name: VLLM_EMBEDDING_TLS_VERIFY
              valueFrom:
                secretKeyRef:
                  key: VLLM_EMBEDDING_TLS_VERIFY
                  name: ogx-secret
            - name: EMBEDDING_PROVIDER_MODEL_ID
              value: "<embedding-provider-model-id>"
            - name: POSTGRES_HOST
              value: "<postgres-host>"
            - name: POSTGRES_PORT
              value: "5432"
            - name: POSTGRES_DB
              value: "ogx_metadata"
            - name: POSTGRES_USER
              value: "ogx"
            - name: POSTGRES_PASSWORD
              valueFrom:
                secretKeyRef:
                  key: password
                  name: <secret-name>
            - name: ENABLE_PGVECTOR
              value: "true"
            - name: PGVECTOR_HOST
              value: <postgres-host>
            - name: PGVECTOR_PORT
              value: "5432"
            - name: PGVECTOR_DB
              value: "pgvector"
            - name: PGVECTOR_USER
              valueFrom:
                secretKeyRef:
                  key: pgvector-user
                  name: <secret-name>
            - name: PGVECTOR_PASSWORD
              valueFrom:
                secretKeyRef:
                  key: pgvector-password
                  name: <secret-name>
        storage:
          size: 5Gi
    ```

    !!! note
        The `rh-dev` value is an internal image reference. When you create the `OGXServer` custom resource, the OpenShift AI Operator automatically resolves `rh-dev` to the container image in the appropriate registry. This internal image reference allows the underlying image to update without requiring changes to your custom resource.

    **Example B: OGXServer with Remote PostgreSQL with pgvector**

    Use this example when you want to use a PostgreSQL database with the pgvector extension as the vector store backend. This configuration enables the pgvector provider and reads connection values from a secret. This example uses remote embeddings.

6.  Create the pgvector connection secret:

    ```terminal
    export PGVECTOR_HOST="<pgvector-hostname>"
    export PGVECTOR_PORT="5432"
    export PGVECTOR_DB="<pgvector-database>"
    export PGVECTOR_USER="<pgvector-username>"
    export PGVECTOR_PASSWORD="<pgvector-password>"
    
    oc create secret generic pgvector-connection -n <project-name> \
      --from-literal=PGVECTOR_HOST="$PGVECTOR_HOST" \
      --from-literal=PGVECTOR_PORT="$PGVECTOR_PORT" \
      --from-literal=PGVECTOR_DB="$PGVECTOR_DB" \
      --from-literal=PGVECTOR_USER="$PGVECTOR_USER" \
      --from-literal=PGVECTOR_PASSWORD="$PGVECTOR_PASSWORD"
    ```

7.  In the OpenShift web console, select **Administrator** → **Quick Create** \(![quick create icon](../images/quick-create-icon.png)\) → **Import YAML**, and create a custom resource similar to the following:

    ```yaml
    apiVersion: ogx.io/v1beta1
    kind: OGXserver
    metadata:
      name: lsd-llama-pgvector-remote
    spec:
      replicas: 1
      server:
        containerSpec:
          resources:
            requests:
              cpu: "250m"
              memory: "500Mi"
            limits:
              cpu: 4
              memory: "12Gi"
          env:
            # PostgreSQL metadata store (required in OpenShift AI 3.2)
            - name: POSTGRES_HOST
              value: <postgres-host>
            - name: POSTGRES_PORT
              value: "5432"
            - name: POSTGRES_DB
              value: <postgres-database>
            - name: POSTGRES_USER
              value: <postgres-username>
            - name: POSTGRES_PASSWORD
              valueFrom:
                secretKeyRef:
                  name: <postgres-secret-name>
                  key: <postgres-password-key>
    
            # Remote LLM configuration
            - name: INFERENCE_MODEL
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: INFERENCE_MODEL
            - name: VLLM_URL
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_URL
            - name: VLLM_TLS_VERIFY
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_TLS_VERIFY
            - name: VLLM_API_TOKEN
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_API_TOKEN
            - name: VLLM_MAX_TOKENS
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_MAX_TOKENS
    
            # Remote embedding configuration
            - name: EMBEDDING_MODEL
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: EMBEDDING_MODEL
            - name: EMBEDDING_PROVIDER_MODEL_ID
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: EMBEDDING_PROVIDER_MODEL_ID
            - name: VLLM_EMBEDDING_URL
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_EMBEDDING_URL
            - name: VLLM_EMBEDDING_TLS_VERIFY
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_EMBEDDING_TLS_VERIFY
            - name: VLLM_EMBEDDING_API_TOKEN
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_EMBEDDING_API_TOKEN
            - name: VLLM_EMBEDDING_MAX_TOKENS
              valueFrom:
                secretKeyRef:
                  name: ogx-secret
                  key: VLLM_EMBEDDING_MAX_TOKENS
    
            # Enable and configure pgvector provider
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
    
            - name: FMS_ORCHESTRATOR_URL
              value: "http://localhost"
          name: ogx
          port: 8321
        distribution:
          name: rh-dev
    ```

    !!! note
        The `rh-dev` value is an internal image reference. When you create the `OGXServer` custom resource, the OpenShift AI Operator automatically resolves `rh-dev` to the container image in the appropriate registry. This internal image reference allows the underlying image to update without requiring changes to your custom resource.

8.  Click **Create**.


## Verification

-   In the left navigation, click **Workloads** → **Pods** and verify that the OGX pod is running in the correct namespace.
-   To verify that the OGX Server is running, click the pod name and select the **Logs** tab. Look for output similar to the following:

    ```log
    INFO     2025-05-15 11:23:52,750 __main__:498 server: Listening on ['::', '0.0.0.0']:8321
    INFO:     Started server process [1]
    INFO:     Waiting for application startup.
    INFO     2025-05-15 11:23:52,765 __main__:151 server: Starting up
    INFO:     Application startup complete.
    INFO:     Uvicorn running on http://['::', '0.0.0.0']:8321 (Press CTRL+C to quit)
    ```


!!! tip
    If you switch between vector store configurations, delete the existing pod to ensure the new environment variables and backing store are picked up cleanly.
