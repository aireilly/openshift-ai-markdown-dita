---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Gen AI Studio {#gen-ai-studio-developer-preview-features}

Gen AI Studio in Red Hat OpenShift AI 3.6 includes the following developer preview features.

Gen AI Studio agent configurations as callable API services
:   As a Developer Preview feature, you can now deploy an agent configuration built in the Gen AI Studio playground as a running, callable API service by using Red Hat build of Agent Sandbox. Previously, the playground was a prototyping-only environment, so you had to recreate an agent configuration manually to run it outside the playground. With this release, you can deploy a configured agent, including its model, system prompt, tools, and vector stores, directly from the playground and call it through a responses API endpoint.

    To use this feature, complete the following steps:

    -   Install the Red Hat build of Agent Sandbox Operator.
    -   Enable the `agentConfigManagement` and `genAiAgentDeployment` feature flags.
