---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# KubeRay {#technology-preview-features-3-6-ga-codeflare-sdk-multi-worker-group-support}

KubeRay in Red Hat OpenShift AI 3.6 includes the following technology preview features.

CodeFlare SDK multi-worker group support
:   In OpenShift AI 3.6, you can use the CodeFlare SDK to create Ray clusters with multiple heterogeneous worker groups as a Technology Preview. You can configure different CPU, memory, GPU, and replica requirements for each group, enabling workloads such as CPU-based preprocessing and GPU-based inference within a single cluster. The unified RayCluster object provides a common configuration interface for standalone clusters and RayJob-managed clusters, with WorkerGroup and WorkerSpec objects defining each worker group and its resources.When using Kueue, configure the ClusterQueue with ResourceFlavor resources that cover the resource types required by all worker groups, because Kueue admits or rejects the entire cluster as a unit.
