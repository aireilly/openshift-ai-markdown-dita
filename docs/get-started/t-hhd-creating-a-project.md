---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a project {#t-hhd-creating-a-project}

An AI project is what contains many of the tools you will use inside of OpenShift AI. You can use projects to collaborate with your teammates, and you can create resources such as workbenches \(IDEs\), pipelines, and model deployments from within your project.

## Prerequisites

-   You are logged in to **Red Hat OpenShift AI**. After you log in, the dashboard shows the **Home** page.

    ![Confirming you are logged in to Red Hat OpenShift AI](../images/t-hhd-rhoai-logged-in-verification.png)


## Procedure

1.  From the navigation menu, select **Projects**.

    This page lists the existing projects that you have access to. You can select an existing project or create a new one.

2.  Click **Create project**.

3.  In the **Create project** modal, enter a name and description. Call it **Hospital Helpdesk**.

    ![New project form](../images/t-hhd-new-project-form.png)

4.  Click **Create**.


## Verification

Your project opens in the dashboard.

You can click the tabs to view more information about the project components and project access permissions:

![New project](../images/t-hhd-project-new.png)

-   **Workbenches** are instances of your development and experimentation environment. They typically contain individual development environments \(IDEs\), such as JupyterLab, RStudio, and Code Server.
-   **Pipelines** are a structured series of processes that collect, process, analyze, and visualize data. With AI pipelines, you can automate the execution of notebooks and Python code. By using pipelines, you can automatically ingest data or fine-tune your models on a schedule without having to manually run them in a workbench.
-   **Deployments** serve a model. A deployment exposes APIs to receive data, run the data through your model, and deliver a result, such as a poem you asked for.
-   **Cluster storage** is a persistent volume that retains the files and data you're working on within a workbench.
-   **Connections** point to a data location that you can use for purposes such as configuration parameters and storing models, data, or artifacts.
-   **Roles** allow you to create and customize the roles and their access to this project.
-   **Permissions** define which users and groups can access the project, and what roles they have.
-   **Settings** allow you to set up bias monitoring and Nvidia NIM.

## Next steps

Now that your project is set up, set up some connections to where your data will live: [Data connections](t-hhd-connecting-to-your-data.md)
