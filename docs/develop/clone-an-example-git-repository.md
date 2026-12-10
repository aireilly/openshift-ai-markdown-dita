---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Clone an example Git repository {#clone-an-example-git-repository}

Follow these steps to clone a Git repository from the JupyterLab environment provided with your OpenShift AI workbench.

## Prerequisites

-   You have the https URL and branch for one of the example Git repositories listed in Table 2.2.

## Procedure

1.  From the OpenShift AI dashboard, go to the project where you created a workbench.

2.  Click the link for your workbench. If prompted, log in and allow JupyterLab to authorize your user.

    Your JupyterLab environment window opens.

    The file-browser window shows the files and directories that are saved inside your own personal space in OpenShift AI .

3.  Bring the content of an example Git repo inside your JupyterLab environment:

    1.  On the toolbar, click the **Git Clone** icon.

    2.  Enter a Git https URL.

    3.  Select the **Include submodules** option, and then click **Clone**.

4.  If you want to use a branch other than `main` \(for example, the data processing example repo uses the `stable-3.0` branch\), change the branch:

    1.  In the left navigation bar, click the **Git** icon, and then click **Current Branch** to expand the branches and tags selector panel.

    2.  On the **Branches** tab, in the **Filter** field, enter the branch name.

    3.  Select the branch.

        The current branch changes to the branch that you selected.


## Verification

-   In the file browser, double-click the newly-created directory to see the example files.
