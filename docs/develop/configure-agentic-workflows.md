---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure agentic workflows by using MCP servers {#configure-agentic-workflows}

Connect your AI models to external tools and services through agentic workflows so that your applications can retrieve live data and take actions beyond the model’s training knowledge.

Without access to external tools, an AI application can only draw on its training data. It cannot look up current information, verify facts against live sources, or take actions in external systems on the user’s behalf.

OpenShift AI supports agentic workflows through the Model Context Protocol, helping you:

Extend model capabilities to external services
:   Give models access to external services such as code repositories, databases, and APIs so they can retrieve current information and take actions on the user’s behalf.

Centralize tool access management
:   Configure available tools at the platform level so that all models and agents can discover and use them through a consistent interface.

Validate tool-calling behavior before deployment
:   Test how models interact with external tools in the generative AI playground to verify that responses are accurate and tool calls behave as expected.

## How OpenShift AI supports agentic workflows {#_how_openshift_ai_supports_agentic_workflows .section}

OpenShift AI connects models to external tools through the Model Context Protocol \(MCP\). MCP provides a standard interface that models use to discover available tools, send requests, and process tool responses. A cluster administrator configures MCP servers at the platform level, and users interact with the connected tools through deployed models.

To set up and validate agentic workflows:

1.  Configure MCP servers at the platform level to expose external tools and services to OpenShift AI.
2.  Deploy a model with tool-calling capabilities in your project.
3.  Test tool-calling interactions in the generative AI playground to verify that the model correctly discovers and uses the available tools.
4.  Integrate agentic capabilities into your AI application by connecting it to the configured MCP servers and deployed model.
