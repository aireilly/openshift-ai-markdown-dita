---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a workbench {#t-hhd-creating-a-workbench}

A workbench is an instance of your development and experimentation environment. When you create a workbench, you select a workbench image that has the tools and libraries that you need for developing models.

## Procedure

1.  Navigate to the project detail page for the project that you created in [Create a project](t-hhd-creating-a-project.md).

2.  Click the **Workbenches** tab, and then click the **Create workbench** button.

    ![Create workbench button](../images/t-hhd-ds-project-create-workbench.png)

3.  Enter the name and optionally a description.

    ![Workbench name and description](../images/t-hhd-create-workbench-form-name-desc.png)

    Red Hat provides several supported workbench images. In the **Workbench image** section, you can select one of the default images or a custom image that an administrator has set up for you. The **Data Science** image has the libraries needed for this tutorial.

4.  For the workbench image:

    1.  Select the image that is called **Jupyter \| Data Science \| CPU \| Python 3.12**

    2.  For the image version, leave it at **3.6**.

        ![Workbench image](../images/t-hhd-create-workbench-form-image.png)

5.  If you are going to create a RAG ingestion pipeline, also attach the **Data** **Data Connection**. Click **Attach existing connections** and select **Data** in the dropdown.

    ![Add Data Connection](../images/t-hhd-add-data-connection.png)

6.  Leave the rest as-is and click **Create workbench**.


## Verification

In the **Workbenches** tab for the project, the status of the workbench changes from `Starting` to `Running`.

![Workbench list](../images/t-hhd-ds-project-workbench-list.png)

!!! note
    To change any of the workbench settings, you can edit the workbench.

![Workbench list edit](../images/t-hhd-ds-project-workbench-list-edit.png)

## Next steps

[Import the tutorial files into the JupyterLab environment](t-hhd-importing-files-into-jupyter.md)
