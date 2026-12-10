---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Specify the training file as a dependency {#t-fdt-specifying-the-training-file-as-a-dependency}

Set node properties in your pipeline to specify the training file as a dependency.

## Prerequisites

-   You added two nodes to your pipeline as described in [Add nodes to your pipeline](t-fdt-adding-nodes-to-your-pipeline.md).

## About this task

!!! note
    If you do not set this file dependency, the file is not included in the node when it runs and the training job fails.

## Procedure

1.  Click the `1_experiment_train.ipynb` node.

    ![Select Node 1](../images/t-fdt-wb-pipeline-node-1.png)

2.  In the **Properties** panel, click the **Node Properties** tab.

3.  Scroll down to the **File Dependencies** section and then click **Add**.

    ![Add File Dependency](../images/t-fdt-wb-pipeline-node-1-file-dep.png)

4.  Set the value to `data/*.csv` which has the data to train your model.

5.  Select the **Include Subdirectories** option.

    ![Set File Dependency Value](../images/t-fdt-wb-pipeline-node-1-file-dep-form.png)

6.  **Save** the pipeline.


## Verification

-   The training file is a dependency of the first node in your pipeline.

## Next steps

[Creating output files](t-fdt-creating-and-storing-the-onnx-output-file.md)
