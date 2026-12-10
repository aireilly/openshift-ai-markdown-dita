---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Reuse a saved prompt in a playground session {#reuse-a-saved-prompt-in-a-playground-session}

## Prerequisites

-   You have configured a playground for your project. For more information, see [Configure a playground for your project](configuring-a-playground-for-your-project.md).
-   The MLflow service is available in your project. For more information, see [Working with MLflow](experiment-tracking-with-mlflow.md).
-   One or more prompts have been saved in the project or in a global registry namespace.
-   Optional: An administrator has configured a global prompt registry namespace.

## About this task

If you or a team member have saved system instructions as a prompt, you can load them into a new playground session to continue where you left off or to start from instructions that are known to work well. You can load prompts from your project or from a global registry namespace.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  In the chatbot settings panel, click the **Prompt** tab.

3.  Click **Load Prompt**.

    The **Load prompt** dialog opens.

4.  Select the **Project prompts** or **Global prompts** tab.

5.  Optional: Use the search field to filter prompts by name prefix.

6.  Click a prompt in the table to view its versions in the side panel.

7.  Optional: From the **Version** dropdown, select a specific version.

8.  Click **Load in Playground**.

    The selected prompt version is loaded as the system instructions for the current chatbot configuration.

9.  Optional: If the loaded prompt contains template variables, enter a value for each variable in the input panel under the **Instructions** field.


## Verification

-   The prompt name and version number are displayed in the **Prompt** tab.
-   The **Instructions** field contains the text from the loaded prompt version.
