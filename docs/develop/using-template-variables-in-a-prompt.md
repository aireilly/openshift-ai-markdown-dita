---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use template variables in a prompt {#using-template-variables-in-a-prompt}

## Prerequisites

-   You have configured a playground for your project.
-   The MLflow service is available in your project.

## About this task

You can add template variables to your system instructions so that the same prompt can be reused with different values. Template variables are `{{variable}}` placeholders that are substituted with your values before the prompt is sent to the model.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  In the chatbot settings panel, click the **Prompt** tab.

3.  In the **Instructions** field, write or edit system instructions that include one or more template variables in `{{variable}}` format.

    For example:

    ```text
    You are a helpful assistant that answers questions about {{product_name}}. Always respond in {{language}}.
    ```

    The playground detects the variables and displays a variable input panel under the **Instructions** field. A count badge shows the number of variables detected.

4.  In the variable input panel, enter a value for each variable.

    The values you provide are substituted into the prompt when you run inference. Any variables that you leave empty are substituted with an empty value.

5.  In the chat input field, type a query and click **Send**.

    The model receives the system instructions with your variable values substituted in place of the `{{variable}}` placeholders.


## Verification

-   The variable input panel displays the expected number of variables from your system instructions.
-   Model responses reflect the values you entered for each variable.
