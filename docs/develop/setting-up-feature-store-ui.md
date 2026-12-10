---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set up the Feature Store user interface for initial use {#setting-up-feature-store-UI}

You can use the Feature Store user interface to access a centralized catalog of features and metadata, such as transformation logic and materialization job status. You can also view features, manage entities, and use lineage and search capabilities.

## Prerequisites

-   You have administrator access.
-   You have enabled the Feast Operator.
-   You have created a Feature Store custom resource \(CR\), as described in *Creating a Feature Store instance in a project*.
-   Your REST API server is running.

## About this task

You must enable the Feature Store UI before you can use it.

## Procedure

1.  Log in to OpenShift AI.

2.  Navigate to the Feature Store custom resource \(CR\).

3.  Click the name of your Feature Store instance to open it.

4.  Click the **YAML** tab and add the following label to enable the UI:

    ```yaml
    metadata:
      labels:
        feature-store-ui: enabled
    ```

5.  Click **Save**.

    OpenShift AI creates a pod and initiates the service registry.

    !!! note
        You can apply this label to only one Feature Store instance. Additional Feature Store instances must share the same registry to view the project’s feature metadata.

6.  Navigate to **Workloads** → **CronJobs** and locate the `CronJob` named `feast-<project_name>`.

7.  Click the **Jobs** tab and monitor the pod status for success.

8.  In the OpenShift AI dashboard, navigate to **Develop &amp; train** → **Feature Store**. The Feature Store UI is available.


## Verification

1.  Click **Overview**. If the Feature Store user interface is available, you see the following cards:
    -   Entities
    -   Data sources
    -   Datasets
    -   Features
    -   Feature views
    -   Feature services

## Additional resources

-   [Configuring the feature registry](configuring-the-feature-registry.md)
