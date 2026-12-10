---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Save system instructions as a reusable prompt {#save-system-instructions-as-a-reusable-prompt}

## Prerequisites

-   You have configured a playground for your project. For more information, see [Configure a playground for your project](configuring-a-playground-for-your-project.md).
-   The MLflow service is available in your project. For more information, see [Working with MLflow](experiment-tracking-with-mlflow.md).

## About this task

After you write system instructions that produce effective results, you can save them as a named prompt so that you and your team can reuse them. If you later refine the instructions, saving again creates a new version automatically, so you can track your changes over time.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  In the chatbot settings panel, click the **Prompt** tab.

3.  Write or edit the system instructions in the **Instructions** field.

4.  Click **Save**.

    The **Save prompt** dialog opens.

5.  In the **Name** field, enter a name for the prompt.

6.  Optional: In the **Commit message** field, describe your changes.

7.  Click **Create**.

    The prompt is saved to your project.

8.  To update a saved prompt and create a new version, click **Edit** and update the system instructions.

9.  Click **Save**.

    The **New prompt version** dialog opens with the version number auto-incremented.

10. Optional: In the **Commit message** field, describe what changed in this version.

11. Click **Save**.

12. If you loaded a prompt from a global registry namespace, the **Save** button is not available. Click **Save As** to save a copy to your project namespace. In the dialog, enter a name for the local copy and click **Create**.

    If your system instructions contain template variables written as `{{variable}}` placeholders, the variables are preserved when you save the prompt. Team members who load the saved prompt can enter their own values for each variable at runtime.


## Verification

-   The prompt name and version number are displayed in the **Prompt** tab.
-   If you used **Save As** for a global prompt, the copy is displayed in your project namespace.
