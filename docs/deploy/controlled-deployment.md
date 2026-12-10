---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Validate inference workload changes with controlled deployment {#controlled-deployment}

You can use controlled deployment with Distributed Inference with llm-d to validate engine upgrades, model version rotations, and configuration changes on a fraction of production traffic before committing to a full rollout. You deploy two or more versions of an inference workload side by side in the same routing group, control the traffic fraction each version receives using declarative weight-based traffic splitting, and compare per-version Prometheus metrics in real time.
