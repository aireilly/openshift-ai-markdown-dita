---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage Ray clusters from within a Jupyter notebook {#managing-ray-clusters-from-within-a-jupyter-notebook}

You can use interactive browser controls to simplify Ray cluster tasks when working within a Jupyter notebook.

## Prerequisites

-   You can access a data science cluster that is configured to run distributed workloads as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
-   You can access the following software from your data science cluster:
    -   A Ray cluster image that is compatible with your hardware architecture
    -   The data sets and models to be used by the workload
    -   The Python dependencies for the workload, either in a Ray image or in your own Python Package Index \(PyPI\) server
-   You can access a project that contains a workbench, and the workbench is running a default workbench image that contains the CodeFlare SDK, for example, the **Standard Data Science** workbench. For information about projects and workbenches, see [Working on projects](header-rhoai-3-set-up-your-development-environment.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.
-   You have logged in to Red Hat OpenShift AI, started your workbench, and logged in to JupyterLab.
-   You have downloaded the demo Jupyter notebooks provided by the CodeFlare SDK, as described in [Downloading the demo Jupyter notebooks from the CodeFlare SDK](downloading-the-demo-jupyter-notebooks-from-the-codeflare-sdk.md).

## About this task

The interactive browser controls provide an alternative to the equivalent commands, but do not replace them. You can continue to manage the Ray clusters by running commands within the Jupyter notebook, for ease of use in scripts and pipelines.

Several different interactive browser controls are available:

-   When you run a cell that provides the cluster configuration, the Jupyter notebook automatically shows the controls for starting or deleting the cluster.
-   You can run the `view_clusters()` command to add controls that provide the following functionality:

    -   View a list of the Ray clusters that you can access.
    -   View cluster information, such as cluster status and allocated resources, for the selected Ray cluster. You can view this information from within the Jupyter notebook, without switching to the OpenShift console or the Ray dashboard.
    -   Open the Ray dashboard directly from the Jupyter notebook, to view the submitted jobs.
    -   Refresh the Ray cluster list and the cluster information for the selected cluster.

    You can add these controls to existing Jupyter notebooks, or manage the Ray clusters from a separate Jupyter notebook.


The `3_widget_example.ipynb` demo Jupyter notebook shows all of the available interactive browser controls. In the example in this procedure, you create a new Jupyter notebook to manage the Ray clusters, similar to the example provided in the `3_widget_example.ipynb` demo Jupyter notebook.

## Procedure

1.  Run all of the demo Jupyter notebooks in the order indicated by the file-name prefix \(`0_`, `1_`, and so on\), as described in [Running the demo Jupyter notebooks from the CodeFlare SDK](running-the-demo-jupyter-notebooks-from-the-codeflare-sdk.md).

2.  In each demo Jupyter notebook, when you run the cluster configuration step, the following interactive controls are automatically shown in the Jupyter notebook:

    -   **Cluster Apply**: You can click this button to start the Ray cluster. When you click this button, a message indicates whether the cluster was successfully created.

        !!! note
            The **Cluster Apply** button runs `cluster.apply()` with a limited timeout. If mTLS certificate generation does not complete within that timeout, tick the **Wait for Cluster** checkbox before clicking **Cluster Apply**, or call `cluster.apply()` or `cluster.wait_ready()` directly from the Jupyter notebook.

    -   **Cluster Down**: You can click this button to delete the Ray cluster. This button is equivalent to the `cluster.down()` command. The cluster is deleted immediately; you are not prompted to confirm the deletion. When you click this button, a message indicates whether the cluster was successfully deleted.
    -   **Wait for Cluster**: You can select this option to specify that the notebook cell should wait for the Ray cluster dashboard to be ready before proceeding to the next step. This option is equivalent to the `cluster.wait_ready()` command.
3.  In the JupyterLab interface, create a new Jupyter notebook to manage the Ray clusters, as follows:

    1.  Click **File &gt; New &gt; Notebook**. Specify your preferred Python version, and then click **Select**.

        A new Jupyter notebook file is created with the `.ipynb` file name extension.

    2.  Add the following code to a cell in the new Jupyter notebook:

        **Code to import the required packages**

        ```bash
        from codeflare_sdk import TokenAuthentication, view_clusters
        ```

        The `view_clusters` package provides the interactive browser controls for listing the clusters, showing the cluster details, opening the Ray dashboard, and refreshing the cluster data.

    3.  Add a new notebook cell, and add the following code to the new cell:

        **Code to authenticate**

        ```bash
        auth = TokenAuthentication(
            token = "XXXXX",
            server = "XXXXX",
            skip_tls=False
        )
        auth.login()
        ```

        For information about how to find the token and server values, see [Running the demo Jupyter notebooks from the CodeFlare SDK](running-the-demo-jupyter-notebooks-from-the-codeflare-sdk.md).

    4.  Add a new notebook cell, and add the following code to the new cell:

        **Code to view clusters in the current project**

        ```bash
        view_clusters()
        ```

        When you run the `view_clusters()` command with no arguments specified, you generate a list of all of the Ray clusters in the *current* project, and display information similar to the `cluster.details()` function.

        If you have access to another project, you can list the Ray clusters in that project by specifying the project name as shown in the following example:

        **Code to view clusters in another project**

        ```bash
        view_clusters("my_second_project")
        ```

    5.  Click **File &gt; Save Notebook As**, enter `demo-notebooks/guided-demos/manage_ray_clusters.ipynb`, and click **Save**.

4.  In the `demo-notebooks/guided-demos/manage_ray_clusters.ipynb` Jupyter notebook, select each cell in turn, and click **Run &gt; Run selected cell**.

5.  When you run the cell with the `view_clusters()` function, the output depends on whether any Ray clusters exist.

    If no Ray clusters exist, the following text is shown, where `[project-name]` is the name of the target project:

    ```bash
    No clusters found in the [project-name] namespace.
    ```

    Otherwise, the Jupyter notebook shows the following information about the existing Ray clusters:

    -   **Select an existing cluster**

        Under this heading, a toggle button is shown for each existing cluster. Click a cluster name to select the cluster. The cluster details section is updated to show details about the selected cluster; for example, cluster name, OpenShift AI project name, cluster resource information, and cluster status.

    -   **Delete cluster**

        Click this button to delete the selected cluster. This button is equivalent to the **Cluster Down** button. The cluster is deleted immediately; you are not prompted to confirm the deletion. A message indicates whether the cluster was successfully deleted, and the corresponding button is no longer shown under the **Select an existing cluster** heading.

    -   **View Jobs**

        Click this button to open the **Jobs** tab in the Ray dashboard for the selected cluster, and view details of the submitted jobs. The corresponding URL is shown in the Jupyter notebook.

    -   **Open Ray Dashboard**

        Click this button to open the **Overview** tab in the Ray dashboard for the selected cluster. The corresponding URL is shown in the Jupyter notebook.

    -   **Refresh Data**

        Click this button to refresh the list of Ray clusters, and the cluster details for the selected cluster, on demand. The cluster details are automatically refreshed when you select a cluster and when you delete the selected cluster.


## Verification

1.  The demo Jupyter notebooks run to completion without errors.
2.  In the `manage_ray_clusters.ipynb` Jupyter notebook, the output from the `view_clusters()` function is correct.
