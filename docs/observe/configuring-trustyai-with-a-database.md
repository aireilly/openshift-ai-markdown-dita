---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure TrustyAI with a database {#configuring-trustyai-with-a-database}

Configure TrustyAI to store data in MariaDB instead of a persistent volume claim \(PVC\) to improve scalability and data management.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have enabled the TrustyAI component, as described in [Enabling the TrustyAI component](enabling-trustyai-component.md).
-   The data scientist has created a project, as described in [Creating a project](../develop/creating-a-project.md), that contains the models that the data scientist wants to monitor.
-   If you are configuring the TrustyAI service with a MariaDB database, your database must already be in your cluster and use MariaDB version 10.3 or later. However, Red Hat recommends that you use at least MariaDB version 10.5.

!!! note
    The transport security layer \(TLS\) protocol does not work with the MariaDB operator 0.29 or later versions.

    The MariaDB operator for `s390x` is not supported at this time.

    MySQL databases are not supported at this time.

## About this task

Provide TrustyAI with a database configuration secret before deployment. You can create a secret or specify the name of an existing Kubernetes secret within your project.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Optional: If you want to use a TLS connection between TrustyAI and the database, create a TrustyAI service database TLS secret that uses the same certificates that you want to use for the database.

    1.  Create a YAML file to contain your TLS secret and add the following code:

        ```
        apiVersion: v1
        kind: Secret
        metadata:
          name: <service_name>-db-tls
        type: kubernetes.io/tls
        data:
          tls.crt: |
            <TLS CERTIFICATE>
        
          tls.key: |
            <TLS KEY>
        ```

    2.  Save the file with the file name **_&lt;service\_name&gt;_-db-tls.yaml**. For example, if your service name is `trustyai-service`, save the file as **trustyai-service-db-tls.yaml**.

    3.  Apply the YAML file in the project that contains the models that the data scientist wants to monitor:

        ```
        $ oc apply -f <service_name>-db-tls.yaml -n <project_name>
        ```

3.  Create a secret \(or specify an existing one\) that has your database credentials.

    1.  Create a YAML file to contain your secret and add the following code:

        ```
        apiVersion: v1
        kind: Secret
        metadata:
          name: db-credentials
        type: Opaque
        stringData:
          databaseKind: <mariadb>
          databaseUsername: <TrustyAI_username>
          databasePassword: <TrustyAI_password>
          databaseService: mariadb-service
          databasePort: '3306'
          databaseGeneration: update
          databaseName: trustyai_service
        ```

        Where:

        1.  The only currently supported `databaseKind` value is `mariadb`.
        2.  The username you want TrustyAI to use when interfacing with the database.
        3.  The password that TrustyAI must use when connecting to the database.
        4.  The Kubernetes \(K8s\) service that TrustyAI must use when connecting to the database \(the default `mariadb`\).
        5.  The port that TrustyAI must use when connecting to the database \(default is 3306\).
        6.  The database schema generation strategy to be used by TrustyAI. It is the setting for the [`quarkus.hibernate-orm.database.generation`](https://quarkus.io/version/3.20/guides/hibernate-orm#quarkus-hibernate-orm_quarkus-hibernate-orm-database-generation) argument, which determines how TrustyAI interacts with the database on its initial connection. Set to `none`, `create`, `drop-and-create`, `drop`, `update`, or `validate`.
        7.  The name of the individual database within the database service that the username and password authenticate to, as well as the specific database name that TrustyAI should read and write to on the database server.
    2.  Save the file with the file name **db-credentials.yaml**. You will need this name later when you install or change the TrustyAI service.

    3.  Apply the YAML file in the project that contains the models that the data scientist wants to monitor:

        ```
        $ oc apply -f db-credentials.yaml -n <project_name>
        ```

4.  If you are installing TrustyAI for the first time on a project, continue to [Installing the TrustyAI service for a project](installing-trustyai-service.md).

    If you already installed TrustyAI on a project, you can migrate the existing TrustyAI service from using a PVC to using a database.

    1.  Create a YAML file to update the TrustyAI service custom resource \(CR\) and add the following code:

        ```
        apiVersion: trustyai.opendatahub.io/v1
        kind: TrustyAIService
        metadata:
          annotations:
            trustyai.opendatahub.io/db-migration: "true"
          name: trustyai-service
        spec:
          storage:
            format: "DATABASE"
            folder: "/inputs"
              size: "1Gi"
            databaseConfigurations: <database_secret_credentials>
          data:
            filename: "data.csv"
          metrics:
            schedule: "5s"
        ```

        Where:

        1.  Set to `true` to prompt the migration from PVC to database storage.
        2.  The name of the TrustyAI service instance.
        3.  The storage format for the data. Set this field to `DATABASE`.
        4.  The location within the PVC where you were storing the data. This must match the value specified in the existing CR.
        5.  The size of the data to request.
        6.  The name of the secret with your database credentials that you created in an earlier step. For example, `db-credentials`.
        7.  The suffix for the existing stored data files. This must match the value specified in the existing CR.
        8.  The interval at which to calculate the metrics. The default is `5s`. The duration is specified with the ISO-8601 format. For example, `5s` for 5 seconds, `5m` for 5 minutes, and `5h` for 5 hours.
    2.  Save the file. For example, **trustyai\_crd.yaml**.

    3.  Apply the new TrustyAI service CR to the project that contains the models that the data scientist wants to monitor:

        ```
        $ oc apply -f trustyai_crd.yaml -n <project_name>
        ```
