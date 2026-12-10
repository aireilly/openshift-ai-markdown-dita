---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Build AI applications {#build-ai-applications}

Build generative AI applications that produce accurate, trustworthy results for your users by combining model selection, prompt engineering, data retrieval, quality evaluation, and safety controls into a single workflow on one platform for grounded large language model \(LLM\) responses.

A foundation model on its own does not know anything about your organization’s documents, policies, or domain-specific data. Without a way to connect model responses to relevant internal context, applications hallucinate answers, return outdated information, or produce results that users cannot trust.

OpenShift AI provides an integrated platform that supports this entire workflow, helping you:

Reach production faster
:   Move from testing prompts to a deployed application within a single platform, instead of stitching together separate tools for model hosting, retrieval, and evaluation.

Ground responses in your data
:   Connect model output to your organization’s documents through retrieval-augmented generation, so applications answer questions using current, authoritative sources.

Improve quality systematically
:   Evaluate and optimize retrieval configurations through automated testing rather than manual trial and error, identifying the best settings for your data before deploying to users.

Protect users from harmful content
:   Filter harmful inputs and outputs before they reach end users, reducing the risk of toxic content, PII exposure, and prompt injection in production.

## How OpenShift AI supports building AI applications {#_how_openshift_ai_supports_building_ai_applications .section}

OpenShift AI provides tools that follow a natural application development workflow. Where you start depends on your goals: explore the model catalog and playground to find the right model, deploy a retrieval stack to ground an existing model in your data, or start with agentic workflows for multi-step reasoning.

**Discover and select a model**: Browse validated models in the model catalog, compare performance data, and deploy or register a model for your use case. **Deploy a unified AI runtime**: Set up OGX as the foundation for inference, retrieval, and tool integration, providing standardized APIs for your application. **Prototype model behavior**: Test prompt strategies in the generative AI playground, compare responses side by side, and export working configurations as code templates. **Connect your data through a vector database**: Deploy a vector database to store document embeddings, enabling your application to retrieve relevant context during inference. **Build retrieval-augmented generation workflows**: Ingest documents, generate embeddings, and configure retrieval so your application grounds responses in your data. **Evaluate and optimize retrieval quality**: Test retrieval strategies and use AutoRAG to find the best combination of chunking, embedding, and retrieval settings. **Extend with agentic workflows**: Build agent-based applications that use tools and multi-step reasoning for complex tasks. **Add safety guardrails**: Connect your application to guardrail endpoints that filter harmful inputs and outputs.
