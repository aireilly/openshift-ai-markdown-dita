---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Disable component resource customization {#disabling-component-resource-customization}

You can disable customization of component deployment resources, and restore default values, by adding the `opendatahub.io/managed: true` annotation to the YAML file for the component deployment.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.

## About this task

!!! important
    Manually removing or setting the `opendatahub.io/managed: true` annotation to `false` after manually adding it to the YAML file for a component deployment might cause unexpected cluster issues.

    To remove the annotation from a deployment, use the steps described in [Re-enabling component resource customization](reenabling-component-resource-customization.dita).

## Procedure

1.  Log in to the OpenShift console as a cluster administrator.

2.  In the **Administrator** perspective, click **Workloads** → **Deployments**.

3.  From the **Project** drop-down list, select `redhat-ods-applications`.

4.  In the **Name** column, click the name of the deployment for the component to which you want to add the annotation.

    !!! note
        For more information about the deployment names for each component, see [Overview of component resource customization](reenabling-component-resource-customization.dita).

5.  On the **Deployment details** page that opens, click the **YAML** tab.

6.  Find the `metadata.annotations:` section.

7.  Add the `opendatahub.io/managed: true` annotation.

    ```
    metadata:
      annotations:
         opendatahub.io/managed: true
    ```

8.  Click **Save**.

9.  Click **Reload**.


## Verification

-   The `opendatahub.io/managed: true` annotation is displayed in the YAML file for the component deployment.
