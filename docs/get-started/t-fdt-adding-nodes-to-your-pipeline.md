---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add nodes to your pipeline {#t-fdt-adding-nodes-to-your-pipeline}

Add some steps, or **nodes**, in your pipeline for the `1_experiment_train.ipynb` and `2_save_model.ipynb` notebooks.

## Prerequisites

-   You created a pipeline file as described in [title](t-fdt-creating-a-pipeline.md)

## Procedure

1.  From the JupyterLab file-browser panel, drag the `1_experiment_train.ipynb` and `2_save_model.ipynb` notebooks onto the pipeline canvas.

    ![Drag and Drop Notebooks](../images/t-fdt-wb-pipeline-drag-drop.png)

2.  Click the output port of `1_experiment_train.ipynb` and drag a connecting line to the input port of `2_save_model.ipynb`.

    ![Connect Nodes](../images/t-fdt-wb-pipeline-connect-nodes.png)

3.  Save the pipeline.


## Verification

-   Your pipeline has two nodes.

## Next steps

[Specify the training file as a dependency](t-fdt-specifying-the-training-file-as-a-dependency.md)
