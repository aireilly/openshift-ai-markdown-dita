---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Disable node caching in Elyra {#disabling-node-caching-in-elyra}

You can use the Elyra feature in OpenShift AI to cache components, or "nodes", within your AI pipelines. When a pipeline component runs, Elyra stores its outputs by default.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project.
-   You have created and configured a pipeline server within the project that contains your workbench.

    !!! important
        To ensure that the runtime configuration is created by default, you must create the pipeline server before you create the workbench.

-   You have created a workbench with a workbench image that contains the Elyra extension \(Standard Data Science, TensorFlow, TrustyAI, ROCm-PyTorch, ROCm-TensorFlow, or PyTorch\), as described in [Creating a workbench and selecting an IDE](creating-a-workbench-select-ide.md).
-   You have started the workbench and opened the JupyterLab interface, as described in [Accessing your workbench IDE](accessing-your-workbench-ide.md).

    !!! important
        The Elyra pipeline editor is available in specific workbench images only. To use Elyra, the workbench must be based on a JupyterLab image that includes the Elyra extension. The Elyra extension is not available in code-server or RStudio IDEs, and it is not included in Minimal Python workbenches. Supported JupyterLab-based images such as Standard Data Science, TensorFlow, PyTorch, TrustyAI, and ROCm variants include the Elyra extension.

-   You have access to S3-compatible storage.
-   You have created a pipeline in JupyterLab.

## About this task

For more information about AI pipelines caching, see [Overview of pipelines caching](overview-of-pipelines-caching.md).

If you do not want your component output to be cached, you can disable this feature for a single node or for all of the nodes in your pipeline.

## Procedure

1.  After you open JupyterLab, confirm that the JupyterLab launcher is automatically displayed.

2.  Open the pipeline that includes the nodes that you want to modify.

3.  Right-click the node that you want to edit, and then click **Open Properties**.

4.  To disable caching on a single node, complete the following steps:

    1.  Click the **Node Properties** tab in the slide-out menu on the right.

    2.  Under **Additional Properties**, click the option bar under **Disable node caching** that is automatically populated with **Use runtime default**.

    3.  Select **True**.

5.  To disable caching for all nodes on your pipeline, complete the following steps:

    1.  Click the **Pipeline Properties** tab in the slide-out menu on the right.

    2.  Under **Node Defaults**, click the option bar under **Disable node caching** that is automatically populated with **Use runtime default**.

    3.  Select **True**.


## Verification

-   To verify that caching is disabled for a single node, check that node runs are re-executed in your target runtime environment.
-   To verify that caching is disabled for all nodes on your pipeline, check that your entire pipeline runs are re-executed in your target runtime environment.
