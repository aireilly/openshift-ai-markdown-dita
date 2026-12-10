---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a workbench for distributed training {#creating-a-workbench-for-distributed-training}

Create a workbench with the appropriate resources to run a distributed training or tuning job.

## Prerequisites

-   You can access an OpenShift cluster that has sufficient worker nodes with supported accelerators to run your training or tuning job.
-   Your cluster administrator has configured the cluster as follows:
-   Installed and activated the Red Hat build of Kueue Operator, as described in [Configuring workload management with Kueue](../administer/configuring-workload-management-with-kueue.md).
    -   Installed Red Hat OpenShift AI with the required distributed training components, as described in [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md) \(for disconnected environments, see [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md)\).
    -   Configured the distributed training resources, as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
    -   Configured supported accelerators, as described in [Working with accelerators](../configure/header-set-up-hardware-profiles-and-accelerators.md).

## Procedure

1.  Log in to the Red Hat OpenShift AI web console.

2.  If you want to add the workbench to an existing project, open the project and proceed to the next step.

    If you want to add the workbench to a new project, create the project as follows:

    1.  In the left navigation pane, click **Projects**, and click **Create project**.

    2.  Enter a project name, and optionally a description, and click **Create**. The project details page opens, with the **Overview** tab selected by default.

3.  Create a workbench as follows:

    1.  On the project details page, click the **Workbench** tab, and click **Create workbench**.

    2.  Enter a workbench name, and optionally a description.

    3.  In the **Workbench image** section, from the **Image selection** list, select the appropriate image for your training or tuning job. If project-scoped images exist, the **Image selection** list includes subheadings to distinguish between global images and project-scoped images.

        For example, to run the example fine-tuning job described in [Fine-tuning a model by using Kubeflow Training](fine-tuning-a-model-by-using-kubeflow-training.md), select **PyTorch**.

    4.  In the **Deployment size** section, from the **Hardware profile** list, select a suitable hardware profile for your workbench.

        If project-scoped hardware profiles exist, the **Hardware profile** list includes subheadings to distinguish between global hardware profiles and project-scoped hardware profiles.

        The hardware profile specifies the number of CPUs and the amount of memory allocated to the container, setting the guaranteed minimum \(request\) and maximum \(limit\) for both.

    5.  If you want to change the default values, click **Customize resource requests and limit** and enter new minimum \(request\) and maximum \(limit\) values.

    6.  In the **Cluster storage** section, click either **Attach existing storage** or **Create storage** to specify the storage details so that you can share data between the workbench and the training or tuning runs.

        For example, to run the example fine-tuning job described in [Fine-tuning a model by using Kubeflow Training](fine-tuning-a-model-by-using-kubeflow-training.md), specify a storage class with ReadWriteMany \(RWX\) capability.

    7.  Review the storage configuration and click **Create workbench**.


## Verification

On the **Workbenches** tab, the status changes from **Starting** to **Running**.

<related-links>
&#10;    <link href="creating-a-project.md" format="markdown">&#10;      <linktext>Creating a project</linktext>&#10;    </link>&#10;    <link href="creating-a-workbench-select-ide.md" format="markdown">&#10;      <linktext>Creating a workbench and selecting an IDE</linktext>&#10;    </link>&#10;    <link href="develop-in-notebooks.md" format="markdown">&#10;      <linktext>Working in your data science IDE</linktext>&#10;    </link>&#10;    <link format="html" href="https://access.redhat.com/articles/rhoai-supported-configs-3.x" scope="external">&#10;      <linktext>Supported Configurations for 3.x</linktext>&#10;    </link>&#10;  
</related-links>
