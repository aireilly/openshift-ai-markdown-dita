---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Hardware profiles and accelerators {#set-up-hardware-profiles-and-accelerators}

Enable accelerator devices and define hardware profiles so data scientists can request the right GPU and AI accelerator resources for their workloads.

AI/ML workloads such as model training and large language model inference require specialized hardware — GPUs and AI accelerators — that must be explicitly enabled and configured on the platform. Without this setup, data scientists cannot access accelerator devices or request specific hardware configurations, resulting in delays and ad-hoc resource requests to the platform administrator.

OpenShift AI supports NVIDIA GPUs, AMD GPUs, Intel Gaudi AI accelerators, and IBM Spyre accelerators, and provides hardware profiles to manage how teams consume these resources to help you achieve the following goals:

**Self-service compute**: Data scientists can select the right hardware for their workloads directly from the dashboard, without requiring administrator intervention for each request. **Consistent resource allocation**: Hardware profiles standardize how teams request and consume accelerator resources, with defined limits for CPU, memory, and accelerator counts. **Efficient GPU utilization**: Features like GPU time-slicing allow multiple workloads to share limited GPU resources, maximizing hardware investment.

## How OpenShift AI supports hardware and accelerator setup {#_how_openshift_ai_supports_hardware_and_accelerator_setup .section}

OpenShift AI separates accelerator enablement from resource allocation, so you can enable hardware at the cluster level and then control how teams consume it through profiles. To set up hardware profiles and accelerators, review the following areas:

-   Enable accelerator devices by installing the required operators and drivers for your hardware: the NVIDIA GPU Operator, AMD GPU Operator, Intel Gaudi AI Operator, or IBM Spyre Operator.
-   Define hardware profiles that specify resource limits, tolerations, and node selectors so teams request consistent compute configurations.
-   Set recommended accelerators for workbench images and serving runtimes so the appropriate GPU is pre-selected for each environment.
-   Configure GPU time-slicing to share GPUs across multiple workloads when hardware is limited.
