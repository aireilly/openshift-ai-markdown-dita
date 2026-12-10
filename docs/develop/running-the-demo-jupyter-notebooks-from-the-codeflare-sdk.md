---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run the demo Jupyter notebooks from the CodeFlare SDK {#running-the-demo-jupyter-notebooks-from-the-codeflare-sdk}

To run the demo Jupyter notebooks from the CodeFlare SDK, you must provide environment-specific information.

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

In the examples in this procedure, you edit the demo Jupyter notebooks in JupyterLab to provide the required information, and then run the Jupyter notebooks.

## Procedure

1.  Check whether your cluster administrator has defined a *default* local queue for the Ray cluster.

    You can use the `codeflare_sdk.list_local_queues()` function to view all local queues in your current namespace, and the resource flavors associated with each local queue.

    Alternatively, you can use the OpenShift web console as follows:

    1.  In the OpenShift web console, select your project from the **Project** list.

    2.  Click **Search**, and from the **Resources** list, select **LocalQueue** to show the list of local queues for your project.

        If no local queue is listed, contact your cluster administrator.

    3.  Review the details of each local queue:

        <div>

        1.  Click the local queue name.
        2.  Click the **YAML** tab, and review the `metadata.annotations` section.

            If the `kueue.x-k8s.io/default-queue` annotation is set to `'true'`, the queue is configured as the default local queue.

            !!! note
                If your cluster administrator does not define a default local queue, you must specify a local queue in each Jupyter notebook.

        </div>

2.  In the JupyterLab interface, open the **demo-notebooks &gt; guided-demos** folder.

3.  Open all of the Jupyter notebooks by double-clicking each Jupyter notebook file.

    Jupyter notebook files have the `.ipynb` file name extension.

4.  In each Jupyter notebook, ensure that the `import` section imports the required components from the CodeFlare SDK, as follows:

    **Example import section**

    ```bash
    from codeflare_sdk import Cluster, ClusterConfiguration, TokenAuthentication
    ```

5.  In each Jupyter notebook, update the `TokenAuthentication` section to provide the `token` and `server` details to authenticate to the OpenShift cluster by using the CodeFlare SDK.

    For information about how to find the server and token details, see [Using the cluster server and token to authenticate](using-the-cluster-server-and-token-to-authenticate.dita).

6.  Optional: If you want to use custom certificates, update the `TokenAuthentication` section to add the `ca_cert_path` parameter to specify the location of the custom certificates, as shown in the following example:

    **Example authentication section**

    ```bash
    auth = TokenAuthentication(
        token = "XXXXX",
        server = "XXXXX",
        skip_tls=False,
        ca_cert_path="/path/to/cert"
    )
    auth.login()
    ```

    Alternatively, you can set the `CF_SDK_CA_CERT_PATH` environment variable to specify the location of the custom certificates.

7.  In each Jupyter notebook, update the cluster configuration section as follows:

    1.  If the `namespace` value is specified, replace the example value with the name of your project.

        If you omit this line, the Ray cluster is created in the current project.

    2.  If the `image` value is specified, replace the example value with a link to a suitable Ray cluster image. The Python version in the Ray cluster image must be the same as the Python version in the workbench.

        If you omit this line, one of the following Ray cluster images is used by default, based on the Python version detected in the workbench:

        <div>

        -   Python 3.9: `quay.io/modh/ray:2.35.0-py39-cu121`
        -   Python 3.11: `quay.io/modh/ray:2.47.1-py311-cu121`

        </div>

        The default Ray images are compatible with NVIDIA GPUs that are supported by the specified CUDA version. The default images are AMD64 images, which might not work on other architectures.

        Additional ROCm-compatible Ray cluster images are available, which are compatible with AMD accelerators that are supported by the specified ROCm version. These images are AMD64 images, which might not work on other architectures.

        For information about the latest available training images and their preinstalled packages, including the CUDA and ROCm versions, see [Supported Configurations for 3.x](https://access.redhat.com/articles/rhoai-supported-configs-3.x).

    3.  If your cluster administrator has not configured a default local queue, specify the local queue for the Ray cluster, as shown in the following example:

        **Example local queue assignment**

        ```bash
        local_queue="your_local_queue_name"
        ```

    4.  Optional: Assign a dictionary of `labels` parameters to the Ray cluster for identification and management purposes, as shown in the following example:

        **Example labels assignment**

        ```bash
        labels = {"exampleLabel1": "exampleLabel1Value", "exampleLabel2": "exampleLabel2Value"}
        ```

8.  In the `2_basic_interactive.ipynb` Jupyter notebook, note that mTLS client certificates are automatically generated when you run `cluster.apply()` or `cluster.wait_ready()`.

    !!! note
        Mutual Transport Layer Security \(mTLS\) is enabled by default in the Ray component in OpenShift AI. When you run `cluster.apply()` or `cluster.wait_ready()`, the CodeFlare SDK automatically generates and stores the required TLS client certificates.

9.  Run the Jupyter notebooks in the order indicated by the file-name prefix \(`0_`, `1_`, and so on\).

    1.  In each Jupyter notebook, run each cell in turn, and review the cell output.

    2.  If an error is shown, review the output to find information about the problem and the required corrective action. For example, replace any deprecated parameters as instructed. See also [Troubleshooting common problems with distributed workloads for users](troubleshooting-common-problems-with-distributed-workloads-for-users.md).

    3.  For more information about the interactive browser controls that you can use to simplify Ray cluster tasks when working within a Jupyter notebook, see [Managing Ray clusters from within a Jupyter notebook](managing-ray-clusters-from-within-a-jupyter-notebook.md).


## Verification

1.  The Jupyter notebooks run to completion without errors.
2.  In the Jupyter notebooks, the output from the `cluster.status()` function or `cluster.details()` function indicates that the Ray cluster is `Active`.
