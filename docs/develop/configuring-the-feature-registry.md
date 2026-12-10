---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the feature registry {#configuring-the-feature-registry}

By default, when you create a feature instance using the minimal configuration, the registry is a simple SQLite database.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have enabled the Feature Store component, as described in *Enabling the Feature Store component*.
-   You have created a project, as described in [Creating a project](creating-a-project.md). In the following procedure, `my-project` is the name of the project.
-   Your project includes an existing secret that provides credentials for accessing the database that you want to use for the registry. The example in the following procedure requires that you have configured S3.

## About this task

The example in the following procedure shows how to configure an S3 registry.

You can configure other types of registries, such as GCS, SQL, Snowflake, as detailed in the [Feast reference documentation for registries](https://docs.feast.dev/master/reference/registries).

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
     name: sample-s3-registry
     labels:
       feature-store-ui: enabled
    spec:
     feastProject: my_project
     services:
       registry:
         local:
           server:
            restAPI: true
           persistence:
             file:
               path: s3://bucket/registry.db
               s3_additional_kwargs:
                 ServerSideEncryption: AES256
                 ACL: bucket-owner-full-control
                 CacheControl: max-age=3600
    ```

4.  Edit the `services.registry` section to specify values that are specific to your use case.

5.  Click **Create**. You have now configured your registry service and enabled the REST APIs.


## Verification

1.  In the OpenShift console, select **Workloads** → **Pods**.
2.  Make sure that your project \(for example, `my-project`\) is selected.
3.  Find the pod that has the `feast-` prefix, followed by the metadata name that you specified in the CRD configuration, for example, `sample-s3-registry`.
4.  Click the feast pod and then select **Pod details**.
5.  Click **Terminal**.
6.  In the Terminal window, enter the following command to view the configuration, including the S3 registry:

    ```
    $ cat feature_store.yaml
    ```
