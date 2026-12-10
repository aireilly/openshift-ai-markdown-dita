---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage distributed workloads {#managing-distributed-workloads}

In OpenShift AI, distributed workloads like `PyTorchJob`, `RayJob`, and `RayCluster` are created and managed by their respective workload operators. Kueue provides queueing and admission control and integrates with these operators to decide when workloads can run based on cluster-wide quotas.

You can perform advanced configuration for your distributed workloads environment, such as configuring quota management or setting up a cluster for RDMA.
