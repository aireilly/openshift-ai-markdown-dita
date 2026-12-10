---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy EvalHub with the TrustyAI Operator {#evalhub-deploy-with-the-trustyai-operator}

Deploy EvalHub through the TrustyAI Operator as part of the OpenShift AI.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) version 4.12 or later.
-   You have the TrustyAI component in your OpenShift AI `DataScienceCluster` set to `Managed`.
-   You have configured KServe to use `RawDeployment` mode.

## Procedure

1.  Create a Secret containing the PostgreSQL connection string. The Secret must contain a `db-url` key with a valid PostgreSQL connection URI:

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: evalhub-db-credentials
    type: Opaque
    stringData:
      db-url: "postgres://evalhub:changeme@postgresql.evalhub.svc.cluster.local:5432/evalhub"
    ```

    !!! note
        Replace the hostname, credentials including the `changeme` placeholder, and database name to match your PostgreSQL deployment.

2.  Apply the created `evalhub-db-credentials.yaml`:

    ```terminal
    $ oc apply -f evalhub-db-credentials.yaml -n <namespace>
    ```

3.  Create an EvalHub custom resource to deploy the service, such as `evalhub_cr.yaml`:

    ```yaml
    apiVersion: trustyai.opendatahub.io/v1
    kind: EvalHub
    metadata:
      name: evalhub
    spec:
      replicas: 1
      database:
        type: postgresql
        secret: evalhub-db-credentials
      providers:
        - lm-evaluation-harness
        - garak
        - guidellm
      collections:
        - safety-and-fairness-v1
      env:
        - name: MLFLOW_TRACKING_URI
          value: "http://mlflow.mlflow.svc.cluster.local:5000"
    ```

    where:

    `replicas` defines the number of EvalHub pods to create.

    `database.type` defines the storage backend. Set to `postgresql` for PostgreSQL.

    `database.secret` defines the name of a Secret containing the PostgreSQL connection string.

    `providers` defines the list of evaluation provider configurations to load at startup.

    `collections` defines the list of benchmark collections to load at startup.

    `otel` defines the OpenTelemetry exporter configuration for traces and metrics \(optional\).

    `env` defines the environment variables to set in the EvalHub deployment containers.

4.  Apply the custom resource to the cluster:

    ```terminal
    $ oc apply -f evalhub_cr.yaml -n <namespace>
    ```

    !!! note
        Use a dedicated namespace for EvalHub rather than `redhat-ods-applications`. The `redhat-ods-applications` namespace has NetworkPolicies that restrict cross-namespace traffic, which requires additional labeling on tenant namespaces. For more information, see [evalhub-set-up-a-tenant-namespace.md\#](evalhub-set-up-a-tenant-namespace.md).

    The TrustyAI Operator automatically reconciles the EvalHub custom resource in your namespace.


## Verification

1.  Confirm that the EvalHub pod is running:

    ```terminal
    $ oc get pods -l app=eval-hub -n <namespace>
    ```

    ```terminal
    NAME                       READY   STATUS    RESTARTS   AGE
    evalhub-7b9f4c6d88-x2k4p  1/1     Running   0          2m
    ```

2.  Query the health endpoint:

    ```terminal
    $ export EVALHUB_URL=https://$(oc get routes evalhub -o jsonpath='{.spec.host}' -n <namespace>)
    $ curl $EVALHUB_URL/api/v1/health | jq .
    ```

    ```json
    {
      "status": "healthy",
      "timestamp": "2026-04-13T10:00:00Z",
      "version": "0.3.0",
      "uptime": 3600000000000,
    }
    ```
