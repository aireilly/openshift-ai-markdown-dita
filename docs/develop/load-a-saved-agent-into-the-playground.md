---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Load a saved agent into the playground {#load-a-saved-agent-into-the-playground}

## Prerequisites

-   You have configured a playground for your project.
-   One or more agents have been saved in the project.
-   The `agentConfigManagement` Developer Preview feature flag is enabled. For more information, see [Dashboard configuration options](../configure/ref-dashboard-configuration-options.md).

## About this task

!!! important
    Saved agents is a Developer Preview feature only. Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to upcoming product features in advance of their possible inclusion in a Red Hat product offering, enabling customers to test functionality and provide feedback during the development process. These features might not have any documentation, are subject to change or removal at any time, and testing is limited. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

You can load a saved agent into the playground to resume work or to start from a saved configuration. Loading an agent restores all captured settings, including the model, inference parameters, prompt, knowledge sources, and Model Context Protocol \(MCP\) servers.

## Procedure

1.  To load an agent from the playground:

    1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

    2.  In the playground header, click the menu and select **Load agent**.

        The **Load agent** dialog opens and displays a table of saved agents in the current project.

    3.  Locate the agent that you want to load and click **Load agent**.

        All captured settings are restored in the playground. The agent name is displayed in the playground header.

2.  To load an agent from the AI asset endpoints page:

    1.  From the OpenShift AI dashboard, click **Gen AI studio** → **AI asset endpoints**.

    2.  Click the **Agents** tab.

    3.  Locate the agent that you want to load and click **Try in Playground**.

        The playground opens with the agent loaded.


## Verification

-   The agent name is displayed in the playground header.
-   The model, inference parameters, prompt, knowledge source, and MCP server settings match the saved agent.
