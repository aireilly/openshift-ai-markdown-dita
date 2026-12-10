---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit an existing Feature Store instance {#editing-an-existing-feature-store-instance}

The examples in this document describe how to customize a Feature Store instance by creating a new custom resource definition \(CRD\). Alternatively, you can customize an existing feature instance.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have created a Feature Store instance, as described in *Deploying a Feature Store instance in a project*.

## Procedure

1.  In the OpenShift console, select **Administration** → **CustomResourceDefinitions**.

2.  To filter the list, in the **Search by Name** field, enter **feature**.

3.  Click the **FeatureStore** CRD and then click **Instances**.

4.  Select the instance that you want to edit, and then click **YAML**.

5.  In the YAML editor, edit the configuration.

6.  Click **Save** and then click **Reload**.


## Verification

The Feature Store instance CRD deploys successfully.
