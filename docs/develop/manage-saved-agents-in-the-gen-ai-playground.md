---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage saved agents in the gen AI playground {#manage-saved-agents-in-the-gen-ai-playground}

## Prerequisites

-   One or more agents have been saved in the project.
-   The `agentConfigManagement` Developer Preview feature flag is enabled. For more information, see [Dashboard configuration options](../configure/ref-dashboard-configuration-options.md).

## About this task

!!! important
    Saved agents is a Developer Preview feature only. Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to upcoming product features in advance of their possible inclusion in a Red Hat product offering, enabling customers to test functionality and provide feedback during the development process. These features might not have any documentation, are subject to change or removal at any time, and testing is limited. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

You can browse, create variant copies of, rename, and delete saved agents from the **Agents** tab on the **AI asset endpoints** page or from the playground header menu. These operations help you organize experiments and keep saved agents up to date.

## Procedure

1.  To create a variant copy of an agent:

    1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

    2.  Load an existing agent into the playground.

    3.  Adjust the configuration as needed for your variant experiment.

    4.  In the playground header, click the menu and select **Save as new agent**.

        The **Save as new agent** dialog opens.

    5.  In the **Agent name** field, enter a name for the new variant.

    6.  Optional: In the **Description** field, describe how this variant differs from the original.

    7.  Click **Save as**.

        A new agent is created with the modified configuration. The original agent remains unchanged.

2.  To rename an agent or update its description:

    1.  From the OpenShift AI dashboard, click **Gen AI studio** → **AI asset endpoints**.

    2.  Click the **Agents** tab.

    3.  Locate the agent that you want to rename.

    4.  Click the action menu \(**⋮**\) for the agent and select **Edit**.

        The **Edit agent** dialog opens.

    5.  Update the **Name** or **Description** fields as needed.

    6.  Click **Save**.

3.  To delete an agent:

    1.  From the OpenShift AI dashboard, click **Gen AI studio** → **AI asset endpoints**.

    2.  Click the **Agents** tab.

    3.  Locate the agent that you want to delete.

    4.  Click the action menu \(**⋮**\) for the agent and select **Delete**.

    5.  In the confirmation dialog, click **Delete**.

        The agent is permanently removed from the project namespace.

4.  To clear the loaded agent from the playground:

    1.  In the playground header, click the menu and select **Clear agent**.

        The playground returns to its default state with no agent loaded.


## Verification

-   The updated agent list on the **Agents** tab reflects your changes.
