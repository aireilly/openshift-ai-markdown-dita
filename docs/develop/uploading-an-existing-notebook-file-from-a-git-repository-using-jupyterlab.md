---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Upload an existing notebook file from a Git repository by using JupyterLab {#uploading-an-existing-notebook-file-from-a-git-repository-using-jupyterlab}

You can use the JupyterLab user interface to clone a Git repository into your workspace to continue your work or integrate files from an external project.

## Prerequisites

-   You have a launched and running workbench based on a JupyterLab image.
-   Read access for the Git repository you want to clone.

## Procedure

1.  Copy the HTTPS URL for the Git repository.

    -   In GitHub, click **⤓ Code** → **HTTPS** and then click the **Copy URL to clipboard** icon.
    -   In GitLab, click **Code** and then click the **Copy URL** icon under **Clone with HTTPS**.
2.  In the JupyterLab interface, click the **Git Clone** button \(![Git Clone button](../images/jupyterlab-git-clone-button.png)\).

    You can also click **Git** → **Clone a repository** in the menu, or click the Git icon \(![Git button](../images/jupyterlab-git-button.png)\) and click the **Clone a repository** button.

    The **Clone a repo** dialog opens.

3.  Enter the HTTPS URL of the repository that contains your notebook file.

4.  Click **CLONE**.

5.  If prompted, enter your username and password for the Git repository.


## Verification

-   Check that the contents of the repository are visible in the file browser in JupyterLab, or run the `ls` command in the terminal to verify that the repository shows as a directory.
