---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AI Core Platform {#GUID-59790270-c206-45a9-9110-7000155c558a}

AI Core Platform includes the following features in technology preview.

MIG allocation via DRA partitionable devices
:   Hardware profiles support NVIDIA Multi-Instance GPU \(MIG\) allocation through the Kubernetes Dynamic Resource Allocation \(DRA\) framework as a Technology Preview feature. The`HardwareProfile` custom resource includes a new `spec.dra.resourceClaimTemplateName` field that references an existing `ResourceClaimTemplate` in the workload's namespace. This enables workloads to request specialized hardware resources dynamically at runtime instead of using static node configuration. Administrators must manually create and manage the referenced `ResourceClaimTemplate` in each namespace where the profile is used. This feature is available through YAML configuration only and does not include dashboard UI support in this release.

GPU allocation and utilization showback metrics with Kueue
:   Kueue workload management exposes GPU allocation and utilization metrics for showback and chargeback reporting as a Technology Preview feature. Platform administrators can configure Kueue to track both GPU allocation \(via Kueue's built-in metrics\) and actual GPU utilization \(via NVIDIA DCGM telemetry through the GPU Operator\). Tenant attribution is supported through Kueue CustomMetricLabels, which enable multi-tenant showback by associating metrics with specific namespaces or organizational units. Metrics are exposed through Prometheus and can be integrated with observability dashboards for resource accountability and cost allocation workflows.
