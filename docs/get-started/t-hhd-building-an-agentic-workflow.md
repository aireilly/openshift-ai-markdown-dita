---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Build an agentic workflow {#t-hhd-building-an-agentic-workflow}

Earlier, the OGX server ran the agent loop for you. In this section, you run the loop yourself in code with LangGraph, which gives you more control over how the agent tracks state, calls tools, and pauses for human input.

## Prerequisites

-   You have deployed the MCP ticketing server as described in [Deploy an MCP server](t-hhd-deploying-an-mcp-server.md).
-   You have set up a workbench as described in [Create a workbench](t-hhd-creating-a-workbench.md).

## Procedure

1.  Open the notebook [`3_agent.ipynb`](https://github.com/rh-aiservices-bu/hospital-helpdesk/blob/main/3_agent.ipynb) in your workbench and complete it. Then, continue this tutorial.


## Verification

1.  At the end of the notebook, you see outputs similar to this.

    You can also see the intermediate tool calls the agent makes and which tool it chooses. This is a smaller model, so it might not always choose or interpret the tools correctly.

    ![Tool response](../images/t-hhd-tool-response.png)

2.  In the OpenShift AI dashboard, select **Observe &amp; Monitor** &gt; **Agent observability**, and then review the traces.

    With MLflow autologging, you get more detail this time on exactly how the agent runs.

    ![Tool response](../images/t-hhd-mlflow-results.png)
