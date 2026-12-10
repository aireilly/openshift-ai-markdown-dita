---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Perform model evaluations in the dashboard {#performing-model-evaluations-in-the-dashboard}

Use LM-Eval through the Red Hat OpenShift AI dashboard to test generative language models across a wide variety of evaluation tasks.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI with administrator privileges.
-   You have enabled the TrustyAI component, as described in [Enable the TrustyAI component](../observe/enabling-trustyai-component.md).
-   You have created a project in OpenShift AI.
-   You have deployed an LLM model in your project.

    !!! note
        -   By default, the **Develop &amp; train** → **Evaluations** page is hidden from the dashboard navigation menu. To show the **Develop &amp; train** → **Evaluations** page in the dashboard, go to the `OdhDashboardConfig` custom resource \(CR\) in Red Hat OpenShift AI and set the `disableLMEval` value to false. For more information about enabling dashboard configuration options, see [Dashboard configuration options](../configure/ref-dashboard-configuration-options.md).
        -   On IBM Z \(s390x\), Evaluations are not available in the OpenShift AI dashboard because the Evaluation Stack UI depends on MLflow, which is not supported on this architecture.


## About this task

!!! important
    Model evaluation through the dashboard is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process. For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  In the dashboard, click **Develop &amp; train** → **Evaluations**. The Evaluations page opens. It contains:

    1.  A **Start evaluation run** button. If you have not run any previous evaluations, only this button is displayed.

    2.  A list of evaluations you have previously run, if any exist.

    3.  A **Project** dropdown option you can click to show the evaluations relating to one project instead of all projects.

    4.  A filter to sort your evaluations by model or evaluation name.

        The following table outlines the elements and functions of the evaluations list:

        <table>
        <thead>
        <tr><th>Property</th><th>Function</th></tr>
        </thead>
        <tbody>
        <tr><td><p>Evaluation</p></td><td><p>The name of the evaluation.</p></td></tr>
        <tr><td><p>Model</p></td><td><p>The model that was used in the evaluation.</p></td></tr>
        <tr><td><p>Evaluated</p></td><td><p>The date and time when the evaluation was created.</p></td></tr>
        <tr><td><p>Status</p></td><td><p>The status of your evaluation: running, completed, or failed.</p></td></tr>
        <tr><td><p>More options icon</p></td><td><p>Click this icon to access the options to delete the evaluation, or download the evaluation log in JSON format.</p></td></tr>
        </tbody>
        </table>

2.  From the **Project** dropdown menu, select the namespace of the project where you want to evaluate the model.

3.  Click the **Start evaluation run** button. The Model evaluation form is displayed.

4.  Fill in the details of the form. The model argument summary is displayed after you complete the form details:

    1.  **Model name**: Select a model from all the deployed LLMs in your project.

    2.  **Evaluation name**: Give your evaluation a unique name.

    3.  **Tasks**: Choose one or more evaluation tasks against which to measure your LLM. The 100 most common evaluation tasks are supported.

    4.  **Model type**: Choose the type of model based on the type of prompt-formatting you use:

        <div>

        1.  **Local-completion**: You assemble the entire prompt chain yourself. Use this when you want to evaluate models that take a plain text prompt and return a continuation.
        2.  **Local-chat-completion**: The framework injects roles or templates automatically. Use this for models that simulate a conversation by taking a list of chat messages with roles like `user` and `assistant` and reply appropriately.

        </div>
    5.  **Security settings**:

        <div>

        1.  **Available online**: Choose **enable** to allow your model to access the internet to download datasets.
        2.  **Trust remote code**: Choose **enable** to allow your model to trust code from outside of the project namespace.

            !!! note
                The **Security settings** section is grayed out if the security option in global settings is set to `active`.

        </div>

5.  Observe that a model argument summary is displayed as soon as you fill in the form details.

6.  Complete the tokenizer settings:

    1.  **Tokenized requests**: If set to `true`, the evaluation requests are broken down into tokens. If set to `false`, the evaluation dataset remains as raw text.

    2.  **Tokenizer**: Type the model’s tokenizer URL that is required for the evaluations.

7.  Click **Evaluate**. The screen returns to the model evaluation page of your project and your job is displayed in the evaluations list.

    !!! note
        -   It can take time for your evaluation to complete, depending on factors including hardware support, model size, and the type of evaluation task\(s\). The status column reports the current status of the evaluation: *completed*, *running*, or *failed*.
        -   If your evaluation fails, the evaluation pod logs in your cluster provide more information.
