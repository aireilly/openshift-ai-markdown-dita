---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot playground issues {#troubleshooting-playground-issues}

If you encounter issues while using the playground, see the following scenarios and solutions:

**The model thinks indefinitely**

**Problem** After sending a query, the model shows a thinking indicator but never returns a response.

**Cause** This issue often occurs when the query or the accumulated context exceeds the maximum context length configured for the model.

**Solution**

1.  In the OpenShift AI dashboard, click the **Applications** menu and select **OpenShift Console**.
2.  Go to your project namespace.
3.  Check the logs for the following pods:
    -   The playground pod: `lsd-genai-playground-<pod_id>`
    -   The model serving pod: `<model_name>-predictor-<pod_id>`
4.  Look for errors related to context length limits or memory \(OOM\) constraints.

**The model does not use retrieval augmented generation data**

**Problem** The model answers questions by using its training data instead of searching the uploaded RAG documents.

**Solution**

In the **Prompt** tab of the settings panel, update the system instructions to explicitly force the use of the search tool.

-   **Example:** "You MUST use the `file_search` tool to obtain updated information."
-   **Example:** "Always search the knowledge base before answering questions about company policies."

**MCP servers are missing from the UI**

**Problem** The **MCP** tab is empty or not visible in the settings panel.

**Cause** MCP servers must be configured at the cluster level by an administrator.

**Solution**

Contact your OpenShift AI administrator to configure the required MCP servers. Administrators can find a list of available servers in the Red Hat OpenShift AI documentation.

**The model fails to call MCP tools**

**Problem** The model attempts to use a tool but fails, or outputs raw XML tags such as `<tool_call>`.

**Cause**

-   The model does not support tool calling.
-   The vLLM runtime arguments are missing or incorrect.
-   Some models might output raw tags if the correct reasoning parser is not available in the current vLLM version.

**Solution**

1.  Verify the model supports tool calling on its Hugging Face model card.
2.  In the model’s deployment settings, ensure the following **Custom Runtime Arguments** are present:
    -   `--enable-auto-tool-choice`
    -   `--tool-call-parser`
    -   `--chat-template`
3.  The playground automatically separates reasoning content from response content for models that produce `<think>` tags. If the model continues to display reasoning output, you can add `/no_think` to your prompt as a vLLM model-level directive to suppress reasoning tags at the inference server level.

**Image upload succeeds but model returns an error**

**Problem** An image uploads successfully but the model fails to analyze it or returns an empty response.

**Solution**

1.  Verify the model supports vision input by checking its model card.
2.  Check the model’s runtime arguments. Vision models typically require `--trust-remote-code` and `--limit-mm-per-prompt`.
3.  Check the model serving pod logs for errors.

**Audio transcription fails or returns empty**

**Problem** Audio upload completes but transcription fails. An error alert is displayed instead of the "Transcription complete" toast.

**Solution**

Check the error message:

-   "No speech detected": The audio file contains silence. Try a different recording.
-   "Transcription timed out": Try a shorter audio file or check the ASR model pod health.
-   "Audio transcription failed": Check model status, authentication, and network connectivity.

**Global prompts do not appear after configuration**

**Problem** After an administrator configures the global prompt registry namespace, no global prompts appear in the prompt browser.

**Cause** The dashboard polls the configuration every 30 seconds. Changes can take up to 60 seconds to propagate.

**Solution**

1.  Wait up to 60 seconds for the changes to take effect.
2.  Verify that the `mlflow-view` RoleBinding exists in the target namespace:

    ```terminal
    $ oc get rolebindings -n <namespace> | grep mlflow-view
    ```

    If the RoleBinding does not exist, verify that an MLflow server instance is running in the target namespace. The MLflow Operator creates RBAC bindings only when an active MLflow server is present.


**Save fails with permission denied**

**Problem** Clicking **Save** on a modified prompt fails with a "Permission denied" error.

**Cause** Your write access to the prompt’s namespace was revoked after you loaded the prompt.

**Solution**

Click **Save As** to save a copy of the prompt to your project namespace.
