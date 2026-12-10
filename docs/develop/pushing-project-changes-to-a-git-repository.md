---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Push project changes to a Git repository {#pushing-project-changes-to-a-git-repository}

To build and deploy your application in a production environment, upload your work to a remote Git repository.

## Prerequisites

-   You have opened a Jupyter notebook in the JupyterLab interface.
-   You have added the relevant Git repository to your workbench.
-   You have permission to push changes to the relevant Git repository.
-   You have installed the Git version control extension.

## Procedure

1.  Click **File** → **Save All** to save any unsaved changes.

2.  Click the Git icon \(![Git button](../images/jupyterlab-git-button.png)\) to open the Git pane in the JupyterLab interface.

3.  Confirm that your changed files appear under **Changed**.

    If your changed files appear under **Untracked**, click **Git** → **Simple Staging** to enable a simplified Git process.

4.  Commit your changes.

    1.  Ensure that all files under **Changed** have a blue checkmark beside them.

    2.  In the **Summary** field, enter a brief description of the changes you made.

    3.  Click **Commit**.

5.  Click **Git** → **Push to Remote** to push your changes to the remote repository.

6.  When prompted, enter your Git credentials and click **OK**.


## Verification

-   Your most recently pushed changes are visible in the remote Git repository.
