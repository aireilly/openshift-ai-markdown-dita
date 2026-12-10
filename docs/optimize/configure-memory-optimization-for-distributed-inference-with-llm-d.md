---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure memory optimization for Distributed Inference with llm-d {#GUID-a4ed4781-3c93-4c66-8343-17e0882134cf}

Extend effective KV cache capacity by moving cache blocks from GPU memory to CPU memory and to a filesystem tier.

Hierarchical KV cache tiering extends the effective capacity of the KV cache beyond GPU memory. Previously computed prefixes remain available in CPU memory and on a filesystem, so a workload can serve longer contexts and more concurrent requests without adding GPUs.
