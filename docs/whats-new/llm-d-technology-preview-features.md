---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distributed inference with llm-d {#llm-d-technology-preview-features}

llm-d in Red Hat OpenShift AI 3.6 includes the following technology preview features.

Multimodal-Aware Prefix Cache Routing in llm-d
:   Platform Operators running multimodal models can route requests containing shared images, audio, or video to pods that already hold the corresponding key-value \(KV\) cache entries. The scheduler factors multimodal content into its prefix cache affinity scoring alongside text, so repeated content avoids redundant encoding and prefill work.

Wide EP for llm-d on OpenShift \+ NVIDIA
:   Platform Operators can deploy large Mixture-of-Experts \(MoE\) models across multiple NVIDIA GPU nodes using wide expert parallelism \(EP\). Experts are distributed across GPUs spanning multiple nodes, so models that exceed single-node GPU memory can be served at production scale without hardware upgrades.
