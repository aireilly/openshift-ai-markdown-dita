---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Push project changes in code-server to a Git repository {#pushing-project-changes-in-code-server-to-a-git-repository}

To build and deploy your application in a production environment, upload your work to a remote Git repository.

## Prerequisites

-   You have a running code-server workbench.
-   You have added the relevant Git repository in code-server.
-   You have permission to push changes to the relevant Git repository.
-   You have installed the Git version control extension.

## Procedure

1.  In your code-server window, from the Activity Bar, select the menu icon \(![Menu icon](../images/codeserver-menu-icon.png)\) → **File** → **Save All** to save any unsaved changes.

2.  Click the **Source Control** icon \(![Source Control icon](../images/codeserver-source-control-icon.png)\) to open the Source Control pane.

3.  Confirm that your changed files appear under **Changes**.

4.  Next to the **Changes** heading, click the **Stage All Changes** button \(\+\).

    The staged files move to the **Staged Changes** section.

5.  In the **Message** field, enter a brief description of the changes you made.

6.  Next to the **Commit** button, click the **More Actions…​** button, and then click **Commit &amp; Sync**.

7.  If prompted, enter your Git credentials and click **OK**.


## Verification

-   Your most recently pushed changes are visible in the remote Git repository.
