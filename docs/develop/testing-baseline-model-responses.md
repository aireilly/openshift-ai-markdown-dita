---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Test model responses {#testing-baseline-model-responses}

Use the playground to test and evaluate your model responses. You can test a single model or compare two models side-by-side.

## Prerequisites

-   You have configured a playground for your project.
-   At least two models are deployed and available as AI asset endpoints in your project if you want to compare models.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  From the **Model** list in the chat header bar, select the model that you want to test.

3.  Adjust model parameters such as temperature, streaming, and system instructions as needed. For more information about these parameters, see [How model experimentation accelerates model selection](how-model-experimentation-accelerates-model-selection.md).

4.  In the chat input field, enter a query.

    If your system instructions contain template variables, the playground substitutes the values you entered in the variable input panel before sending the prompt to the model.

5.  Click **Send**.

    The model response is displayed in the chat area. The response header shows the name of the model that generated the response.

    !!! note
        After you send a prompt, the **Send** button changes to a **Stop** button. Click it to interrupt the model response.

6.  Optional: To clear the chat history and start a new conversation, click **New Chat**. Your playground configuration settings are preserved.

7.  Optional: To compare two models side-by-side, click **Compare** in the playground configuration panel.

    The playground clears your current chat history and copies your configuration to both chat panels. This action cannot be undone.

    !!! note
        In compare mode, image upload requires all compared models to have the vision capability. If any model in the comparison lacks vision, image upload is disabled. Document upload is always available in compare mode. Audio upload uses the primary model’s ASR settings.

    1.  In the **Model** list for each comparison panel, select a model.

    2.  In the chat input field, enter a prompt to test across both models.

    3.  Click **Send**.

        The playground displays responses from both models simultaneously in separate panels.

    4.  Optional: To remove a model from the comparison, click the **X** in the upper-right corner of that model’s chat panel.
