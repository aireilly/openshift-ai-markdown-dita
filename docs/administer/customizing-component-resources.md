---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize component resources {#customizing-component-resources}

You can customize component deployment resources by updating the `.spec.template.spec.containers.resources` section of the YAML file for the component deployment.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.

## Procedure

1.  Log in to the OpenShift console as a cluster administrator.

2.  In the **Administrator** perspective, click **Workloads** → **Deployments**.

3.  From the **Project** drop-down list, select `redhat-ods-applications`.

4.  In the **Name** column, click the name of the deployment for the component that you want to customize resources for.

    !!! note
        For more information about the deployment names for each component, see [Overview of component resource customization](overview-of-component-resource-customization.md).

5.  On the **Deployment details** page that is displayed, click the **YAML** tab.

6.  Find the `.spec.template.spec.containers.resources` section.

7.  Update the value of the resource that you want to customize. For example, to update the memory limit to 500Mi, make the following change:

    ```
    containers:
            - resources:
                limits:
                    cpu: '2'
                    memory: 500Mi
                requests:
                    cpu: '1'
                    memory: 1Gi
    ```

8.  Click **Save**.

9.  Click **Reload**.


## Verification

-   Log in to OpenShift AI and verify that your resource changes apply.
