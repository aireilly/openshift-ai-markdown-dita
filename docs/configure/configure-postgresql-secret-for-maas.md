---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the database secret for Models-as-a-Service {#configure-postgresql-secret-for-maas}

You must create a secret that contains your PostgreSQL database connection details. This database is required for API key lifecycle management in Models-as-a-Service.

## Prerequisites

-   You have deployed a PostgreSQL database instance, version 14 or later, that is reachable from the OpenShift cluster network. OpenShift AI does not provide a PostgreSQL database. You must provision and manage your own PostgreSQL instance before proceeding.
-   You have access to OpenShift CLI \(`oc`\).
-   You have permissions to create secrets in the infrastructure namespace. The default infrastructure namespace is `redhat-ai-gateway-infra` for OpenShift AI 3.5 and later.

!!! note
    In OpenShift AI 3.5 and later, the `maas-db-config` secret is stored in the infrastructure namespace instead of the `redhat-ods-applications` namespace. To determine the infrastructure namespace for your deployment, query the `MaasTenantConfig` status:

    ```terminal
    $ oc get maastenantconfig default-tenant -n models-as-a-service \
      -o jsonpath='{.status.infraNamespace}'
    ```

## Procedure

1.  Create the `maas-db-config` secret in the infrastructure namespace:

    ```terminal
    $ oc create secret generic maas-db-config \
      -n <infrastructure_namespace> \
      --from-literal=DB_CONNECTION_URL='postgresql://<username>:<password>@<hostname>:<port>/<database>?sslmode=require'
    ```

    where:

    `<infrastructure_namespace>`
    :   Specifies the infrastructure namespace. The default is `redhat-ai-gateway-infra` for OpenShift AI 3.5 and later.

    `<username>`
    :   Specifies the PostgreSQL database username.

    `<password>`
    :   Specifies the PostgreSQL database password.

    `<hostname>`
    :   Specifies the hostname or IP address of the PostgreSQL server.

    `<port>`
    :   Specifies the port number for the PostgreSQL server, typically `5432`.

    `<database>`
    :   Specifies the name of the PostgreSQL database.

        The following example shows a complete connection string:

        ```text
        postgresql://maasadmin:XXXXX@pg.example.com:5432/maasdb?sslmode=require
        ```

2.  Optional: Restart the `maas-api` deployment to apply the configuration if MaaS is already enabled in the `DataScienceCluster` resource:

    ```terminal
    $ oc rollout restart deployment/maas-api -n <infrastructure_namespace>
    ```

    This step is not required if the secret exists before you enable MaaS in the `DataScienceCluster` resource.


## Verification

-   Verify that the `maas-db-config` secret exists in the infrastructure namespace:

    ```terminal
    $ oc get secret maas-db-config -n <infrastructure_namespace>
    ```

    Expected output:

    ```text
    NAME             TYPE     DATA   AGE
    maas-db-config   Opaque   1      5s
    ```


## Next steps

-   [MaaS configuration](maas-configuration.md)
-   [MaasTenantConfig custom resource reference](maas-tenant-config-reference.md)
