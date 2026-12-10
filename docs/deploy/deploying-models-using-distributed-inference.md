---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Deploy models by using Distributed Inference with llm-d {#deploying-models-using-distributed-inference}

Distributed Inference with llm-d is a Kubernetes-native, open-source framework designed for serving large language models \(LLMs\) at scale. You can use Distributed Inference with llm-d to simplify the deployment of generative AI, focusing on high performance and cost-effectiveness across various hardware accelerators.

Key features of Distributed Inference with llm-d include:

-   Efficiently handles large models using optimizations such as prefix-cache aware routing and disaggregated serving.
-   Integrates into a standard Kubernetes environment, where it leverages specialized components like the Envoy proxy to handle networking and routing, and high-performance libraries such as vLLM and NVIDIA Inference Transfer Library \(NIXL\).
-   Tested recipes and well-known presets reduce the complexity of deploying inference at scale, so users can focus on building applications rather than managing infrastructure.
