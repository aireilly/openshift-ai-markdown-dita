---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy an OGX server {#deploying-ogx-server}

OGX allows you to create and deploy a server that enables various APIs for accessing AI services in your OpenShift AI cluster. You can create a `OGXServer` custom resource for your desired use cases. You are responsible for provisioning and managing the PostgreSQL instance.

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have logged in to Red Hat OpenShift AI.
-   You have cluster administrator privileges for your OpenShift cluster.
-   You have activated the OGX Operator in your cluster.
-   You have access to a PostgreSQL version 14 or later instance that is reachable from the OpenShift cluster network.

    !!! note
        On IBM Z and IBM LinuxONE \(`s390x`\), deploy PostgreSQL from an `s390x` image, for example, `registry.redhat.io/rhel9/postgresql-16`.

-   You have PostgreSQL credentials for that instance that allow OGX to create the database and tables.
-   You know the PostgreSQL hostname and database port to use for the `POSTGRES_HOST` and `POSTGRES_PORT` environment variables.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

The included procedure provides an example `OGXServer` CR that deploys a OGX server that enables the following setup:

-   A connection to a vLLM inference service with a `llama32-3b` model.
-   A connection to a remote vector database.
-   Allocated persistent storage.
-   Orchestration endpoints.

!!! note
    On IBM Z and IBM LinuxONE \(`s390x`\), OGX supports inference functionality only. In this example, the vLLM inference connection is supported. The remote vector database connection and the orchestration endpoints are not supported.

!!! note
    Changing the OGX server port, base image or distribution, storage, TLS, or network configuration triggers a rolling update through the OGX Operator and interrupts in-flight requests.

## Procedure

1.  In the OpenShift web console, select **Administrator** → **Quick Create** \(![quick create icon](../images/quick-create-icon.png)\) → **Import YAML**, and create a CR similar to the following example `ogx-custom-server.yaml` file:

    !!! important
        For IBM Z and IBM LinuxONE \(`s390x`\), set `distribution.name` to `rh`. The vLLM inference service referenced by `VLLM_URL` and `INFERENCE_MODEL` must use the `odh-vllm-cpu-rhel9` image, the `--dtype=float32` argument, and a `--max-model-len` value of 2048 or lower.

    **Example ogx-custom-server.yaml**

    ```yaml
    apiVersion: ogx.io/v1beta1
    kind: OGXServer
    metadata:
      name: ogx-custom-server
      namespace: <project-name> # Replace with your OpenShift project
    spec:
      distribution:
        name: rh-dev
      workload:
        replicas: 1
        overrides:
          env:
            - name: VLLM_URL
              value: 'https://llama32-3b.ogx.svc.cluster.local/v1'
            - name: INFERENCE_MODEL
              value: llama32-3b
            - name: VLLM_TLS_VERIFY
              value: 'false'
            - name: POSTGRES_HOST
              value: <postgres-host>
            - name: POSTGRES_PORT
              value: '<postgres-port>' # Default PostgreSQL port is 5432
            - name: POSTGRES_DB
              value: ogx
            - name: POSTGRES_USER
              value: ogx
            - name: POSTGRES_PASSWORD
              valueFrom:
                secretKeyRef:
                  key: password
                  name: postgres-secret # See note below about creating this secret
          name: ogx
          port: 8321
        distribution:
          name: 'rh-dev'
        storage:
          size: 20Gi
          mountPath: <custom-mount-path> ## Defaults to /opt/app-root/src/.ogx/distributions/rh/
    ```

    Create the secret in the same namespace as the `OGXServer` resource. Avoid placing passwords directly on the command line, as they can be stored in shell history. Instead, create a file that contains only the database password and use that file to create the secret, or create the secret by using the OpenShift web console.

    For example:

    ```terminal
    $ oc create secret generic postgres-secret --from-file=password=pg-password.txt -n <project-name>
    $ rm -f pg-password.txt
    ```

    For more information about creating and managing Secrets, see [Providing sensitive data to pods by using secrets](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/nodes/working-with-pods#nodes-pods-secrets).

    Ensure that the file `pg-password.txt` contains only the database password and is deleted after the secret is created.

    OGX automatically creates the metadata database specified by the `POSTGRES_DB` environment variable if it does not already exist, provided that the PostgreSQL user has sufficient privileges.


## Verification

1.  Check that the custom resource was created with the following command:

    ```terminal
    $ oc get ogxserver -n ogx
    ```

2.  Check the running pods with the following command:

    ```terminal
    $ oc get pods -n ogx | grep ogx-custom-server
    ```

3.  Check the logs with the following command:

    ```terminal
    $ oc logs -n ogx -l app=ogx
    ```

    **Example output**

    ```terminal
    INFO: Started server process
    INFO: Waiting for application startup.
    INFO: Application startup complete.
    INFO: Uvicorn running on http://['::', '0.0.0.0']:8321
    ```
