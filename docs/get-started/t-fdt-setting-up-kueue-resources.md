---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# \(Optional\) Set up Kueue resources {#t-fdt-setting-up-kueue-resources}

Distributed training in OpenShift AI uses the Red Hat build of Kueue for admission and scheduling. Before you run the Ray or Training Operator examples in this tutorial, a cluster administrator must install and configure the Red Hat build of Kueue Operator as described in [Kueue workflow](../administer/kueue-workflow.md).

## About this task

Also, you must prepare your tutorial environment so that you can use Kueue for distributing training with the Training Operator.

In the *Distribute training with the Training Operator* section of this tutorial, you implement a distributed training job by using Kueue for managing job resources. With Kueue, you can manage cluster resource quotas and how different workloads consume them.

!!! note
    If you do not intend to use Kueue to schedule your training jobs in the *Distribute training with the Training Operator* section of this tutorial, skip this procedure and continue to the next section, [Create a workbench](t-fdt-creating-a-workbench.md).

## Procedure

1.  In the OpenShift AI dashboard, click the application launcher icon and then select the **OpenShift Console** option.

    ![OpenShift Console Link](../images/t-fdt-ds-project-ocp-link.png)

2.  In the OpenShift console, click **\+** in the top navigation bar, and then click **Import YAML**.

    ![Add resources Icon](../images/t-fdt-ocp-console-add-icon.png)

3.  Click the down arrow next to the project name, and then select your project from the list of projects. If needed, type the name of your project in the **Select project** search field.

    ![Select a project](../images/t-fdt-ocp-console-select-project.png)

4.  Verify that you selected the correct project.

    ![Selected project](../images/t-fdt-ocp-console-project-selected.png)

5.  Copy the following code and paste it into the **Import YAML** editor.

    ```yaml
    ---
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: ResourceFlavor
    metadata:
      name: default-flavor
    ---
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: ClusterQueue
    metadata:
      name: cluster-queue
    spec:
      namespaceSelector: {}
      resourceGroups:
      - coveredResources: ["cpu", "memory"]
        flavors:
        - name: "default-flavor"
          resources:
          - name: "cpu"
            nominalQuota: 4
          - name: "memory"
            nominalQuota: 8Gi
    ---
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: LocalQueue
    metadata:
      name: local-queue
    spec:
      clusterQueue: cluster-queue
    ```

6.  Click **Create**.


## Verification

-   The OpenShift console displays a "Resources successfully created" message with a list of the following resources:
-   `default-flavor`
-   `cluster-queue`
-   `local-queue`

## Next steps

[Create a workbench](t-fdt-creating-a-workbench.md)
