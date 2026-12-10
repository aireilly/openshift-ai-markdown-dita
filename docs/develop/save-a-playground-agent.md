---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Save a playground agent {#save-a-playground-agent}

## Prerequisites

-   You have configured a playground for your project.
-   At least one model is selected in the playground.
-   The `agentConfigManagement` Developer Preview feature flag is enabled. For more information, see [Dashboard configuration options](../configure/ref-dashboard-configuration-options.md).

## About this task

!!! important
    Saved agents is a Developer Preview feature only. Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to upcoming product features in advance of their possible inclusion in a Red Hat product offering, enabling customers to test functionality and provide feedback during the development process. These features might not have any documentation, are subject to change or removal at any time, and testing is limited. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

You can save your playground configuration as a named agent to preserve it across sessions, share it with team members, or use it as a starting point for variant experiments.

## Procedure

1.  To save a new agent:

    1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

    2.  Configure the playground with the model, inference parameters, prompt, knowledge sources, and MCP servers that you want to capture.

    3.  In the playground header, click the menu and select **Save agent**.

        The **Save agent** dialog opens and displays a summary of the configuration that will be saved, including the selected model, prompt, knowledge sources, and MCP servers.

        !!! note
            Playground guardrail settings are not included in a saved agent.

    4.  In the **Agent name** field, enter a descriptive name for the agent.

    5.  Optional: In the **Description** field, describe the use case for this agent.

    6.  Click **Save**.

        The agent is created and the agent name is displayed in the playground header.

2.  To save updates to a loaded agent:

    1.  Make changes to the playground configuration while an agent is loaded.

        An unsaved-changes indicator is displayed in the playground header.

    2.  In the playground header, click the menu and select **Save agent**.

        The **Save agent** dialog opens with the existing agent name and description pre-filled.

    3.  Click **Save** to overwrite the existing agent with your changes.

        The unsaved-changes indicator disappears from the playground header, confirming the save was successful.

        !!! note
            If another user has modified the agent since you loaded it, a conflict warning is displayed. In this case, use **Save as new agent** to create a new agent with your changes.


## Verification

-   The agent name is displayed in the playground header.
-   The agent is displayed in the **Agents** tab on the **AI asset endpoints** page under **Gen AI studio**.
