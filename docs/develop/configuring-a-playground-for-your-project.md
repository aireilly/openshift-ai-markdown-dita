---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a playground for your project {#configuring-a-playground-for-your-project}

Configure a generative AI \(gen AI\) playground for your project so that you can interact with your deployed generative AI models and connect to backend servers such as Model Context Protocol \(MCP\) servers.

## Prerequisites

-   You have created a project.
-   You have deployed a model in your project, the model is in a `Running` state, and you have added your model as an AI asset endpoint.
-   If your cluster administrator has configured Model Context Protocol \(MCP\) servers, they are accessible within your OpenShift environment.
-   If you want to enable tracing for this playground session, your cluster administrator has enabled the platform observability stack and the `genAiTracing` feature flag.

## Procedure

1.  Perform one of the following actions:

    1.  From the OpenShift AI dashboard side navigation menu, click **Gen AI studio** → **Playground**.

        <div>

        1.  Select the project containing your model deployment from the **Project** drop-down list.
        2.  Click **Create playground**.

            The **Configure playground** dialog opens.

        </div>

    2.  From the OpenShift AI dashboard side navigation menu, click **Gen AI studio** → **AI asset endpoints**.

        <div>

        1.  Select the project containing your model deployment from the **Project** drop-down list.
        2.  Click the **Models** tab.
        3.  Locate the model that you want to create a playground for, and then click **Add to playground**.

            The **Configure playground** dialog opens.

        </div>

2.  Select the models that you want to use in this playground instance. For each model, use the **Type** dropdown to select **Inference** or **Embedding**.

3.  Optional: To collect distributed traces for this session, toggle **Enable tracing** in the dialog footer.

    !!! note
        The **Enable tracing** toggle is visible only if your cluster administrator has configured the platform observability stack and enabled the `genAiTracing` feature flag.

4.  Click **Create**.

    Wait for the playground interface to finish loading.


## Verification

-   The playground interface loads successfully with a chat area and a **Configure** panel on the left side.
-   In the **Configure** panel, the **Model** tab displays the selected model.
-   The **Model** list in the chatbot header bar shows the name of your selected model.
-   If a cluster administrator has enabled guardrails, the **Guardrails** tab is visible in the **Configure** panel.
-   If you enabled tracing, inline performance metrics appear beneath each assistant response after you send a chat message.
