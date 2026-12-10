---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install Python packages on your code-server workbench {#installing-python-packages-on-your-code-server-workbench}

You can install Python packages that are not part of the default workbench image by adding the package and the version to a `requirements.txt` file and then running the `pip install` command in a terminal window.

## Prerequisites

-   You have a running code-server workbench.

## About this task

!!! note
    Although you can install packages directly, it is recommended that you use a `requirements.txt` file so that the packages stated in the file can be easily re-used across different workbenches.

## Procedure

1.  In your code-server window, from the Activity Bar, select the menu icon \(![Menu icon](../images/codeserver-menu-icon.png)\) → **File** → **New Text File** to create a new text file.

2.  Add the packages to install to the text file.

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

3.  Save the text file as `requirements.txt`.

4.  From the Activity Bar, select the menu icon \(![Menu icon](../images/codeserver-menu-icon.png)\) → **Terminal** → **New Terminal** to open a terminal window.

5.  Install the packages in `requirements.txt` to your server by using the following command:

    ```
    pip install -r requirements.txt
    ```

    !!! important
        The `pip install` command installs the package on your workbench. However, you must run the `import` statement to use the package in your code.

        ```
        import altair
        ```


## Verification

-   Confirm that the packages in the `requirements.txt` file appear in the list of packages installed on the workbench. See [Viewing Python packages installed on your code-server workbench](viewing-python-packages-installed-on-your-code-server-workbench.dita) for details.
