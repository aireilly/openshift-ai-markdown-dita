---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run code in a notebook {#t-hhd-running-code-in-a-notebook}

A notebook is an environment where you have *cells* that can display formatted text or code.

## Prerequisites

-   You have imported the tutorial files into your JupyterLab environment as described in [Jupyter](t-hhd-importing-files-into-jupyter.md).

## About this task

!!! note
    If you are already familiar with Jupyter, you can [skip to the next section](t-hhd-running-the-playground-code.md).

This is an empty cell:

![Jupyter Cell](../images/t-hhd-cell.png)

This is a cell with some code:

![Jupyter Cell Code](../images/t-hhd-cell-code.png)

Code cells contain Python code that you can run interactively. You can edit the code and then run it. The code does not run on your computer or in the browser. The code runs directly in your connected environment, **Red Hat OpenShift AI**.

You can run a code cell from the notebook interface or from the keyboard:

-   **From the user interface:** Select the cell by clicking inside or next to the cell, and then click **Run** from the toolbar.

    ![Jupyter Run](../images/t-hhd-run-button.png)

-   **From the keyboard:** Press **Ctrl\+Enter** to run a cell, or press **Shift\+Enter** to run the cell and automatically select the next one.

After you run a cell, you can see the result of its code and information about when the code in the cell ran, as shown in this example:

![Jupyter run cell](../images/t-hhd-cell-run.png)

When you save a notebook, the code and the results are saved. You can reopen the notebook to view the results and the code without running it again.

Like a physical notebook, a Jupyter notebook holds your notes alongside your code. You can record notes about your experiments and any parameters you set, and see each cell's output inline. To add notes, switch a cell type from `Code` to `Markdown`.

## Procedure

1.  In your JupyterLab environment, locate the [`0_sandbox.ipynb`](https://github.com/rh-aiservices-bu/hospital-helpdesk/blob/main/0_sandbox.ipynb) file and double-click it to launch the notebook. The notebook opens in a new tab in the content section of the environment.

    ![Notebook 0](../images/t-hhd-jupyter-notebook-0.png)

2.  Experiment by running the existing cells, adding more cells, and creating functions.

    Use this notebook as a sandbox to test code and view results without impacting real data.

3.  Optionally, create a new notebook in which the code cells are run by using a Python 3 kernel:

    1.  Create a new notebook by either selecting **File** &gt; **New** &gt; **Notebook** or by clicking the Python 3 tile in the Notebook section of the launcher window:

        ![New notebook](../images/t-hhd-new-notebook-tile.png)

        You can use different kernels, with different languages or versions, to run in your notebook.


## Next steps

[Run the playground code](t-hhd-running-the-playground-code.md)

## Additional resources

-   [Jupyter website](https://jupyter.org/)
