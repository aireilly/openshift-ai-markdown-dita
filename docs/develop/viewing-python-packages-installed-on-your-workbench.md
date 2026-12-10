---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View Python packages installed on your workbench {#viewing-python-packages-installed-on-your-workbench}

You can check which Python packages are installed on your workbench and which version of the package you have by running the `pip` tool in a notebook cell.

## Prerequisites

-   Log in to JupyterLab and open a Jupyter notebook.

## Procedure

1.  Enter the following in a new cell in your Jupyter notebook:

    ```
    !pip list
    ```

2.  Run the cell.


## Verification

-   The output shows an alphabetical list of all installed Python packages and their versions. For example, if you use the `pip list` command immediately after creating a workbench that uses the **Minimal** image, the first packages shown are similar to the following:

    ```
    Package                           Version
    --------------------------------- ----------
    aiohttp                           3.7.3
    alembic                           1.5.2
    appdirs                           1.4.4
    argo-workflows                    3.6.1
    argon2-cffi                       20.1.0
    async-generator                   1.10
    async-timeout                     3.0.1
    attrdict                          2.0.1
    attrs                             20.3.0
    backcall                          0.2.0
    ```


## Additional resources

-   [Installing Python packages on your workbench](installing-python-packages-on-your-workbench.md)
