---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install Python packages on your workbench {#installing-python-packages-on-your-workbench}

You can install Python packages that are not part of the default workbench by adding the package and the version to a `requirements.txt` file and then running the `pip install` command in a notebook cell.

## Prerequisites

-   Log in to JupyterLab and open a Jupyter notebook.

## About this task

!!! note
    Although you can install packages directly, it is recommended that you use a `requirements.txt` file so that the packages stated in the file can be easily re-used across different workbenches.

## Procedure

1.  Create a new text file using one of the following methods:

    -   Click **\+** to open a new launcher and then click **Text file**.
    -   Click **File** → **New** → **Text File**.
2.  Rename the text file to `requirements.txt`.

    1.  Right-click the name of the file and then click **Rename Text**. The **Rename File** dialog opens.

    2.  Enter `requirements.txt` in the **New Name** field and then click **Rename**.

3.  Add the packages to install to the `requirements.txt` file.

    ```
    altair
    ```

    You can specify the exact version to install by using the `==` \(equal to\) operator, for example:

    ```
    altair==4.1.0
    ```

    !!! note
        Red Hat recommends specifying exact package versions to enhance the stability of your workbench over time. New package versions can introduce undesirable or unexpected changes in your environment’s behavior.

    To install multiple packages at the same time, place each package on a separate line.

4.  Install the packages in `requirements.txt` to your server by using a notebook cell.

    1.  Create a new notebook cell and enter the following command:

        ```
        !pip install -r requirements.txt
        ```

    2.  Run the cell by pressing Shift and Enter.


    !!! important
        The `pip install` command installs the package on your workbench. However, you must run the `import` statement in a code cell to use the package in your code.

        ```
        import altair
        ```


## Verification

-   Confirm that the packages in the `requirements.txt` file appear in the list of packages installed on the workbench. See [Viewing Python packages installed on your workbench](viewing-python-packages-installed-on-your-workbench.md) for details.
