---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure an offline store {#configuring-an-offline-store}

When you create a Feature Store instance that uses the minimal configuration, by default, Feature Store uses a SQLite file-based store for the offline store.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have enabled the Feature Store component, as described in *Enabling the Feature Store component*.
-   You have created a project, as described in [Creating a project](creating-a-project.md). In the following procedure, `my-project` is the name of the project.
-   Your project includes an existing secret that provides credentials for accessing the database that you want to use for the offline store. The example in the following procedure requires that you have configured DuckDB.

## About this task

The example in the following procedure shows how to configure DuckDB for the offline store.

You can configure other offline stores, such as Snowflake, BigQuery, Redshift, as detailed in the [Feast reference documentation for offline stores](https://docs.feast.dev/v0.49-branch/reference/offline-stores).

!!! note
    The example code in the following procedure requires that you edit it with values that are specific to your use case.

## Procedure

1.  In the OpenShift console, click the **Quick Create** \(![quick create icon](../images/quick-create-icon.png)\) icon and then click the **Import YAML** option.

2.  Verify that your project is the selected project.

3.  Copy the following code and paste it into the YAML editor:

    ```yaml
    apiVersion: feast.dev/v1
    kind: FeatureStore
    metadata:
      name: sample-db-persistence
      labels:
        feature-store-ui: enabled
    spec:
      feastProject: my_project
      services:
        offlineStore:
          persistence:
            file:
              type: duckdb
    ```

4.  Edit the `services.offlineStore` section to specify values specific to your use case.

5.  Click **Create**.


## Verification

1.  In the OpenShift console, select **Workloads** → **Pods**.
2.  Make sure that your project \(for example, `my-project`\) is selected.
3.  Find the pod that has the `feast-` prefix, followed by the metadata name that you specified in the CRD configuration, for example, `feast-sample-db-persistence`.
4.  Verify that the status is **Running**.
