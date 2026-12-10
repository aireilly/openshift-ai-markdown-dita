---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Activate the Kubeflow Spark Operator {#activate-the-ks-operator}

You can activate the Kubeflow Spark Operator on your OpenShift cluster by setting its `managementState` to `Managed` in the OpenShift AI Operator `DataScienceCluster` custom resource \(CR\).

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have cluster administrator privileges.
-   You have installed the OpenShift CLI \(`oc`\).
-   You have installed the Red Hat OpenShift AI Operator on your cluster.
-   You have an existing Spark image that you can import to you OpenShift AI cluster.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **Red Hat OpenShift AI Operator** to open its details.

4.  Click the **DataScienceCluster** tab.

5.  Click the **YAML** tab.

    An embedded YAML editor opens, displaying the configuration for the `DataScienceCluster` custom resource.

6.  In the YAML editor, locate the `spec.components` section, navigate the `kubeflowsparkoperator` parameter and update the field.

    ```yaml
    spec:
      components:
        kubeflowsparkoperator:
          managementState: Managed
    ```

7.  Click **Save** to apply your changes.


## Verification

After you activate the Kubeflow Spark Operator, you can verify that it is running in your cluster:

1.  In the OpenShift web console, click **Workloads** → **Pods**.
2.  From the **Project** list, select the **`redhat-ods-applications`** namespace.
3.  Confirm that a pod with the label `app.kubernetes.io/name=kubeflow-spark-operator` is displayed and has a status of **Running**.
