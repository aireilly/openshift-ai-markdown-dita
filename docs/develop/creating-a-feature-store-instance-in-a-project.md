---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a Feature Store instance in a project {#creating-a-feature-store-instance-in-a-project}

You can add an instance of Feature Store to a project by creating a custom resource definition \(CRD\) in the OpenShift console.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have enabled the Feature Store component, as described in *Enabling the Feature Store component*.
-   You have set up your database infrastructure for the online store, offline store, and registry.

    For an example of setting up and running PostgreSQL \(for the registry\) and Redis \(for the online store\), see the Feature Store Operator quick start example: [https://github.com/feast-dev/feast/tree/stable/examples/operator-quickstart](https://github.com/feast-dev/feast/tree/stable/examples/operator-quickstart).

-   You have created a project, as described in [Creating a project](creating-a-project.md). In the following procedure, `my-project` is the name of the project.

## About this task

The following example shows the minimum requirements for a Feature Store CR YAML file:

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: sample
  labels:
    feature-store-ui: enabled
spec:
  feastProject: my_feast_project
```

## Procedure

1.  In the OpenShift console, click the **Quick Create** \(![quick create icon](../images/quick-create-icon.png)\) icon and then click the **Import YAML** option.

2.  Verify that your project is the selected project.

3.  Copy the following code and paste it into the YAML editor:

    ```yaml
    apiVersion: feast.dev/v1
    kind: FeatureStore
    metadata:
      name: sample-git
      labels:
        feature-store-ui: enabled
    spec:
      feastProject: credit_scoring_local
      feastProjectDir:
        git:
          url: https://github.com/feast-dev/feast-credit-score-local-tutorial
          ref: 598a270
      services:
        registry:
          local:
            server:
              restAPI: true
    ```

    The `spec.feastProjectDir` references a Feature Store project that is in the Git repository for a Credit Store tutorial.

4.  Optionally, change the `metadata.name` for the Feature Store instance.

5.  Optionally, edit `feastProject`, which is the namespace for organizing your Feature Store instance. Note that this project is not the OpenShift AI project.

6.  Click **Create**.

    When you create the Feature Store CR in OpenShift, Feature Store starts a remote online feature server, and configures a default registry and an offline store with the local provider.

    A *provider* is a customizable interface that provides default Feature Store components, such as the registry, offline store, and online store, that target a specific environment, ensuring that these components can work together seamlessly. The local provider uses the following default settings:

    -   **Registry:** A SQL registry or local file
    -   **Offline store:** A Parquet file
    -   **Online store:** SQLite

## Verification

1.  In the OpenShift console, select **Workloads** → **Pods**.
2.  Make sure that your project \(for example, my-project\) is selected.
3.  Find the pod that has the `feast-` prefix, followed by the `metadata.name` that you specified in the CRD configuration, for example, `sample-git`.
4.  Verify that the pod status is **Running**.
5.  Click the `feast` pod and then select **Pod details**.
6.  Scroll down to see the online container. This container is the deployment for the online server. It makes the feature server REST API available in the OpenShift cluster.
7.  Scroll up and then click **Terminal**.
8.  Run the following command to verify that the `feast` CLI is installed correctly:

    ```
    $ feast --help
    ```

9.  To view the files for the Feature Store project, enter the following command:

    ```
    $ ls -la
    ```

    You should see output similar to the following:

    ```yaml
    .
    ..
    data
    example_repo.py
    feature_store.yaml
    __init__.py
    __pycache__
    test_workflow.py
    ```

10. To view the `feature_store.yaml` configuration file, enter the following command:

    ```
    $ cat feature_store.yaml
    ```

    You should see output similar to the following:

    ```yaml
    project: my_feast_project
    provider: local
    online_store:
    	path: /feast-data/online_store.db
    	type: sqlite
    registry:
    	path: /feast-data/registry.db
    	registry_type: file
    auth:
    	type: no_auth
    entity_key_serialization_version: 3
    ```


The `feature_store.yaml` file defines the following components:

-   **project** — The namespace for the Feature Store instance. Note that this project refers to the feature project rather than the OpenShift AI project.
-   **provider** — The environment in which Feature Store deploys and operates.
-   **registry** — The location of the feature registry.
-   **online\_store** — The location of the online store.
-   **auth** - The type of authentication and authorization \(`no_auth`, `kubernetes`, or `oidc`\)
-   **entity\_key\_serialization\_version** - Specifies the serialization scheme that Feature Store uses when writing data to the online store.

**NOTE:** Although the `offline_store` location is not included in the `feature_store.yaml` file, the Feature Store instance uses a DASK file-based offline store. In the `feature_store.yaml` file, the registry type is `file` but it uses a simple SQLite database.

## Next steps

-   Optionally, you can customize the default configurations for the offline store, online store, or registry by editing the YAML configuration for the Feature Store CR, as described in *Customizing your Feature Store configuration*.
-   Give your ML engineers and data scientists access to the project so that they can create a workbench. and provide them with a copy of the `feature_store.yaml` file so that they can add it to their workbench IDE, such as Jupyter.
