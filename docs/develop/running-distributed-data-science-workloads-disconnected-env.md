---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run distributed data science workloads in a disconnected environment {#running-distributed-data-science-workloads-disconnected-env}

To run a distributed data science workload in a disconnected environment, you must be able to access a Ray cluster image, and the data sets and Python dependencies used by the workload, from the disconnected environment.

## Prerequisites

-   You have logged in to OpenShift with the `cluster-admin` role.
-   You have access to the disconnected data science cluster.
-   You have installed Red Hat OpenShift AI and created a mirror image as described in [Installing and uninstalling OpenShift AI Self-Managed in a disconnected environment](../install/rhoai-3-install-and-deploy-openshift-ai-in-disconnected-environments.md).
-   You can access the following software from the disconnected cluster:
    -   A Ray cluster image
    -   The data sets and models to be used by the workload
    -   The Python dependencies for the workload, either in a Ray image or in your own Python Package Index \(PyPI\) server that is available from the disconnected cluster
-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that contains a workbench, and the workbench is running a default workbench image that contains the CodeFlare SDK, for example, the **Standard Data Science** workbench. For information about how to create a project, see [Creating a project](creating-a-project.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.

## Procedure

1.  Configure the disconnected data science cluster to run distributed workloads as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).

2.  In the `ClusterConfiguration` section of the Jupyter notebook or pipeline, ensure that the `image` value specifies a Ray cluster image that you can access from the disconnected environment:

    -   Jupyter notebooks use the Ray cluster image to create a Ray cluster when running the notebook cells.
    -   Pipelines use the Ray cluster image to create a Ray cluster during the pipeline run.
3.  If any of the Python packages required by the workload are not available in the Ray cluster, configure the Ray cluster to download the Python packages from a private PyPI server.

    For example, set the `PIP_INDEX_URL` and `PIP_TRUSTED_HOST` environment variables for the Ray cluster, to specify the location of the Python dependencies, as shown in the following example:

    ```
    PIP_INDEX_URL: https://pypi-notebook.apps.mylocation.com/simple
    PIP_TRUSTED_HOST: pypi-notebook.apps.mylocation.com
    ```

    where

    -   `PIP_INDEX_URL` specifies the base URL of your private PyPI server \(the default value is [https://pypi.org](https://pypi.org)\).
    -   `PIP_TRUSTED_HOST` configures Python to mark the specified host as trusted, regardless of whether that host has a valid SSL certificate or is using a secure channel.
4.  Run the distributed data science workload, as described in [Run Ray-based distributed workloads](running-ray-based-distributed-workloads.md) or [Running distributed data science workloads from AI pipelines](running-distributed-data-science-workloads-from-ai-pipelines.md).


## Verification

The Jupyter notebook or pipeline run completes without errors:

-   For Jupyter notebooks, the output from the `cluster.status()` function or `cluster.details()` function indicates that the Ray cluster is `Active`.
-   For pipeline runs, you can view the run details as described in [Viewing the details of a pipeline run](viewing-the-details-of-a-pipeline-run.md).

## Additional resources

-   [Installing and uninstalling Red Hat OpenShift AI in a disconnected environment](../install/rhoai-3-install-and-deploy-openshift-ai-in-disconnected-environments.md)
-   [Ray Clusters documentation](https://docs.ray.io/en/latest/cluster/getting-started.html)
