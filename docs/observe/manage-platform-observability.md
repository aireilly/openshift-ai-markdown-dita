---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage platform observability {#manage-platform-observability}

Use the centralized OpenShift AI observability stack to monitor platform and user workloads, enable metric collection, and extend monitoring with external tools, traces, and alerts.

Red Hat OpenShift AI provides centralized platform observability: an integrated, pre-configured solution for monitoring the health and performance of your OpenShift AI instance, user workloads, and inference workloads.

## Architecture overview {#architecture-overview .section}

The observability stack is managed by the `odh-observability` Operator, which reconciles a single, cluster-scoped `Monitoring` custom resource \(`services.platform.opendatahub.io/v1alpha1`, named `default-monitoring`\). Based on which prerequisite Operators are installed on your cluster, the Operator provisions the following subsystems:

-   **MonitoringStack** \(Prometheus and Thanos\) for metrics
-   **Red Hat build of Tempo** for distributed tracing
-   **OpenTelemetry Collector** for standardized telemetry ingestion
-   **Perses** for built-in dashboards
-   **LokiStack**, optionally, for usage logs and log forwarding

This architecture provides a common set of health metrics and alerts for OpenShift AI components and offers mechanisms to integrate with your existing external observability tools.

!!! important
    Red Hat OpenShift AI does not install, upgrade, or remove the Operators that the observability stack depends on. You must install and manage the lifecycle of these Operators yourself, or by using the reference GitOps repository described in Operator prerequisites.

## How the OpenShift AI Observability stack compares with Cluster Monitoring Operator User Workload Monitoring {#how-the-openshift-ai-observability-stack-compares-with-cluster-monitoring-operator-user-workload-monitoring .section}

The OpenShift Cluster Monitoring Operator \(CMO\) provides cluster-wide User Workload Monitoring \(UWM\) for general Kubernetes workloads. The OpenShift AI observability stack is a separate, purpose-built alternative for AI and inference workloads. It provides per-tenant metric proxies, built-in dashboards for model-serving and platform health, and correlated traces and logs that UWM does not provide on its own.

Adopting the OpenShift AI observability stack is optional. It does not replace UWM automatically, and you can run both side by side. If you want to move your existing UWM-based monitoring to the OpenShift AI observability stack, see Migrating from CMO User Workload Monitoring to the monitoring stack.

## Inference monitoring {#inference-monitoring .section}

The observability stack collects telemetry from inference workloads as well as from platform components.

-   **Metrics**: Model-serving runtimes expose Prometheus metrics. The inference components create `ServiceMonitor` and `PodMonitor` resources, and the stack discovers them through the `monitoring.opendatahub.io/scrape=true` label. The Models dashboard and, for llm-d deployments, the LLM Traffic, LLM Performance, and LLM Utilization dashboards present these metrics.
-   **Traces**: For an `InferenceService`, tracing is opt-in; enable it by setting `spec.tracing`. For an `LLMInferenceService`, the stack configures tracing by default when `spec.traces` is set on the `Monitoring` custom resource, using the `kserve-config-llm-tracing` preset; set `spec.tracing` only to override the destination or sampling rate. The stack's OpenTelemetry Collector receives the spans and Tempo stores them.
-   **Logs**: To forward inference workload logs to Loki, list the workload namespaces in `spec.logs.inferenceNamespaces` on the `Monitoring` custom resource.

To enable and configure telemetry on the workloads themselves, see the model-serving monitoring documentation and Monitoring llm-d deployments.

## Operator prerequisites {#operator-prerequisites .section}

Before you enable the observability stack, install the following Operators:

-   Cluster Observability Operator
-   OpenTelemetry Operator
-   Tempo Operator
-   Perses Operator
-   cert-manager

Install the Loki Operator and the Cluster Logging Operator only if you plan to use usage logs or log forwarding.

You can install these Operators manually, or by using the `odh-gitops` reference repository, which provides both Kustomize manifests and Helm charts for deploying them declaratively.
