---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# vLLM uvicorn access logs for distributed inference {#vllm-uvicorn-access-logs}

You can control vLLM uvicorn access log behavior to balance operational visibility with infrastructure capacity. When you enable access logs for all endpoints, the Endpoint Picker \(EPP\) scheduler generates a high volume of logs. This log volume can overwhelm the OpenShift web console log viewer and consume significant storage in log aggregation infrastructure.

In Red Hat OpenShift AI 3.5, the default `LLMInferenceServiceConfig` template uses the `--disable-access-log-for-endpoints` flag to filter specific endpoint paths. By default, the following endpoints are filtered from access logs:

-   `/health` - Kubernetes liveness and readiness probes
-   `/metrics` - Prometheus metrics scraping
-   `/ping` - Basic connectivity checks

All other endpoints remain visible in access logs, including:

-   `/v1/completions` - Text completion requests
-   `/v1/chat/completions` - Chat completion requests
-   Custom inference endpoints specific to your deployment

This targeted filtering approach restores visibility into inference request traffic while maintaining suppression of noisy health check and metrics endpoints.

**Version-specific behavior**

The logging behavior differs based on the vLLM version deployed:

-   vLLM 0.16 or later - Uses targeted endpoint filtering with `--disable-access-log-for-endpoints /health,/metrics,/ping`. By default, Uvicorn shows inference request logs and suppresses health check logs.
-   vLLM versions below 0.16 - For vLLM versions below 0.16, the platform template reverts to the blanket `--disable-uvicorn-access-log` flag. This behavior disables all uvicorn access logs, including inference requests.

    The version detection and fallback mechanism operates automatically without requiring manual configuration changes. Existing deployments that use pre-0.16 vLLM images continue to function with their original blanket suppression behavior after upgrading to Red Hat OpenShift AI 3.5.


**When to customize endpoint filtering**

The default filtered endpoint list balances operational visibility with log volume for most deployments. You might need to customize the filtered endpoint list in the following scenarios:

-   Your deployment includes custom health check endpoints beyond the standard `/health`, `/metrics`, and `/ping` paths
-   You want to filter additional endpoints that generate high-frequency traffic specific to your application
-   You need to temporarily see health check logs for debugging infrastructure issues
-   You want to reduce the filtered list to see logs for specific endpoints that are currently suppressed

**When to enable all access logs**

You might need to enable access logs for all vLLM endpoints, including health checks and metrics, in the following scenarios:

-   Debugging Kubernetes probe failures that require visibility into health check request patterns
-   Troubleshooting metrics scraping issues that prevent monitoring from functioning correctly
-   Investigating unexpected pod restart behavior that might be related to probe configuration
-   Analyzing complete request patterns during active troubleshooting sessions
