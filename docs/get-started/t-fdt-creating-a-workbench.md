---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a workbench {#t-fdt-creating-a-workbench}

A workbench is an instance of your development and experimentation environment. When you create a workbench, you select a workbench image that has the tools and libraries that you need for developing models.

## Prerequisites

-   You created a `My Storage` connection as described in [Configure storage credentials](t-fdt-storing-data-with-connections.md).
-   If you intend to complete the pipelines section of this tutorial, you configured a pipeline server as described in [Enable AI pipelines](t-fdt-enabling-ai-pipelines.md).
-   If you intend to complete the *Distribute training with the Training Operator* section of this tutorial, you completed the procedure described in [Set up Kueue resource](t-fdt-setting-up-kueue-resources.md).

## Procedure

1.  Navigate to the project detail page for the project that you created in [Create your project](t-fdt-setting-up-your-project.md).

2.  Click the **Workbenches** tab, and then click the **Create workbench** button.

    ![Create workbench button](../images/t-fdt-ds-project-create-workbench.png)

3.  Enter the name and description.

    ![Workbench name and description](../images/t-fdt-create-workbench-form-name-desc.png)

    Red Hat provides several supported workbench images. In the **Workbench image** section, you can select one of the default images or a custom image that an administrator has set up for you. The **Tensorflow** image has the libraries needed for this tutorial.

4.  For the workbench image:

    1.  Select the image that includes **Tensorflow**:

        **Jupyter \| Tensorflow \| CUDA \| Python 3.12**

    2.  For the image version, select **3.6**.

        ![Workbench image](../images/t-fdt-create-workbench-form-image.png)

5.  Under the **Deployment size** section, for **Hardware profile**, select **`default-profile`**.

6.  Keep the default environment variables and storage options.

    ![Workbench storage](../images/t-fdt-create-workbench-form-env-storage.png)

7.  For **Connections**, click **Attach existing connection**.

8.  Select `My Storage` \(the object storage that you configured earlier\) and then click **Attach**.

    ![Connection form](../images/t-fdt-create-workbench-form-data-connection.png)

9.  Click **Create workbench**.


## Verification

In the **Workbenches** tab for the project, the status of the workbench changes from `Starting` to `Running`.

![Workbench list](../images/t-fdt-ds-project-workbench-list.png)

!!! note
    If you made a mistake, you can edit the workbench to make changes.

![Workbench list edit](../images/t-fdt-ds-project-workbench-list-edit.png)

## Next steps

[Import tutorial files](t-fdt-importing-files-into-jupyter.md)
