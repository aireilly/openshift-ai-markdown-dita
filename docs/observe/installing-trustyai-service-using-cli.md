---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the TrustyAI service by using the CLI {#installing-trustyai-service-using-cli}

You can use the OpenShift CLI \(`oc`\) to install an instance of the TrustyAI service.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have configured monitoring for the model serving platform, as described in [Configuring monitoring for the model serving platform](configuring-monitoring-for-the-model-serving-platform.md).
-   You have enabled the TrustyAI component, as described in [Enabling the TrustyAI component](enabling-trustyai-component.md).
-   If you are using TrustyAI with a database instead of PVC, you have configured TrustyAI to use the database, as described in [Configuring TrustyAI with a database](configuring-trustyai-with-a-database.md).
-   The data scientist has created a project, as described in [Creating a project](../develop/creating-a-project.md), that contains the models that the data scientist wants to monitor.

## Procedure

1.  Open a new terminal window.

2.  Follow these steps to log in to your OpenShift cluster as a cluster administrator:

    1.  In the OpenShift web console, click your user name and select **Copy login command**.

    2.  After you have logged in, click **Display token**.

    3.  Copy the **Log in with this token** command and paste it in the OpenShift CLI \(`oc`\).

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

3.  Navigate to the project that contains the models that the data scientist wants to monitor.

    ```
    oc project <project_name>
    ```

    For example:

    ```
    oc project my-project
    ```

4.  Create a `TrustyAIService` custom resource \(CR\) file, for example `trustyai_crd.yaml`:

    **Example CR file for TrustyAI using a database**

    ```
    apiVersion: trustyai.opendatahub.io/v1
    kind: TrustyAIService
    metadata:
      name: trustyai-service
    spec:
      storage:
    	  format: "DATABASE"
    	  size: "1Gi"
    	  databaseConfigurations: <database_secret_credentials>
      metrics:
      	schedule: "5s"
    ```

    Where:

    1.  The name of the TrustyAI service instance.
    2.  The storage format for the data, either `DATABASE` or `PVC` \(persistent volume claim\). Red Hat recommends that you use a database setup for better scalability, performance, and data management in TrustyAI.
    3.  The size of the data to request.
    4.  The name of the secret with your database credentials that you created in [Configuring TrustyAI with a database](configuring-trustyai-with-a-database.md). For example, `db-credentials`.
    5.  The interval at which to calculate the metrics. The default is `5s`. The duration is specified with the ISO-8601 format. For example, `5s` for 5 seconds, `5m` for 5 minutes, and `5h` for 5 hours.
    **Example CR file for TrustyAI using a PVC**

    ```
    apiVersion: trustyai.opendatahub.io/v1
    kind: TrustyAIService
    metadata:
      name: trustyai-service
    spec:
      storage:
    	  format: "PVC"
    	  folder: "/inputs"
    	  size: "1Gi"
      data:
    	  filename: "data.csv"
    	  format: "CSV"
      metrics:
      	schedule: "5s"
      	batchSize: 5000
    ```

    Where:

    1.  The name of the TrustyAI service instance.
    2.  The storage format for the data, either `DATABASE` or `PVC` \(persistent volume claim\).
    3.  The location within the PVC where you want to store the data.
    4.  The size of the PVC to request.
    5.  The suffix for the stored data files.
    6.  The format of the data. Currently, only comma-separated value \(CSV\) format is supported.
    7.  The interval at which to calculate the metrics. The default is `5s`. The duration is specified with the ISO-8601 format. For example, `5s` for 5 seconds, `5m` for 5 minutes, and `5h` for 5 hours.
    8.  \(Optional\) The observation’s historical window size to use for metrics calculation. The default is `5000`, which means that the metrics are calculated using the 5,000 latest inferences.
5.  Add the TrustyAI service’s CR to your project:

    ```
    oc apply -f trustyai_crd.yaml
    ```

    This command returns output similar to the following:

    ```
    trusty-service created
    ```


## Verification

Verify that you installed the TrustyAI service:

```
oc get pods | grep trustyai
```

You should see a response similar to the following:

```
trustyai-service-5d45b5884f-96h5z             1/1     Running
```
