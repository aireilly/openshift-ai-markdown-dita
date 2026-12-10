---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Models-as-a-Service usage monitoring {#maas-observability-overview}

In Red Hat OpenShift AI, you can view Models-as-a-Service \(MaaS\) subscription-level usage metrics in the observability dashboard, including token consumption, request counts, and rate limit violations.

The dashboard is embedded in the OpenShift AI console by using Perses and queries metrics from Prometheus. Access to the dashboard is restricted to cluster administrators.

!!! note
    The observability dashboard is designed for showback reporting, not as a billing-grade metering system. For production chargeback workflows that require precise billing data, access the `Limitador` metrics endpoint directly rather than using Prometheus or the dashboard CSV export.

The dashboard provides the following capabilities:

Overview metrics
:   View high-level statistics including total tokens consumed, total requests, total errors, success rate percentage, and active users.

Filtering
:   Filter metrics by user, subscription, and model to analyze specific usage patterns.

Time range selection
:   View metrics for configurable time periods ranging from the last 5 minutes to the last 14 days, or specify a custom date range.

Token consumption details
:   View a detailed table showing token consumption by user, subscription, and model, including request counts and rate limit violations.

Data export
:   Export usage data in CSV format for cost attribution and showback reporting to finance teams.

**Dashboard metrics:**

The observability dashboard displays the following overview metrics:

**Overview metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Total Tokens</p></td><td><p>The total number of tokens consumed across all requests during the selected time period. This includes both input tokens (from user prompts) and output tokens (from model responses).</p></td></tr>
<tr><td><p>Total Requests</p></td><td><p>The total number of API requests made to MaaS models during the selected time period. Each API call to a model endpoint counts as one request.</p></td></tr>
<tr><td><p>Total Errors</p></td><td><p>The total number of failed requests during the selected time period. This includes requests that failed due to model errors, timeout errors, or other server-side issues.</p></td></tr>
<tr><td><p>Success Rate</p></td><td><p>The percentage of successful inference requests out of all requests made during the selected time period. The dashboard calculates this metric from vLLM success and latency counters. Rate-limited requests (HTTP 429) are excluded from the calculation.</p></td></tr>
<tr><td><p>Active Users</p></td><td><p>The number of unique users who made at least one request during the selected time period. Users are identified by their username from API key ownership or OIDC authentication.</p></td></tr>
</tbody>
</table>

The Token Consumption by User table displays detailed, per-user usage data with the following columns:

**Token consumption table columns**

<table>
<thead>
<tr><th>Column</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>User</p></td><td><p>The username of the user who made the requests. For API key-based requests, this is the user who created the API key. For OIDC-authenticated requests, this is the user’s OIDC identity.</p></td></tr>
<tr><td><p>Subscription</p></td><td><p>The subscription used for the requests. If a user belongs to multiple subscriptions, separate rows appear for each subscription.</p></td></tr>
<tr><td><p>Model</p></td><td><p>The model accessed by the user’s requests. The format is <code>&lt;endpoint-name&gt;/&lt;model-id&gt;</code> for MaaS models.</p></td></tr>
<tr><td><p>Tokens</p></td><td><p>The total number of tokens consumed by this user for this subscription and model combination. Click the column header to sort the table by token consumption.</p></td></tr>
<tr><td><p>Requests</p></td><td><p>The number of API requests made by this user for this subscription and model combination.</p></td></tr>
<tr><td><p>Rate Limited</p></td><td><p>The number of requests that were rejected due to rate limiting (HTTP 429 responses). Rate-limited requests count toward the user’s request total without consuming tokens.</p></td></tr>
</tbody>
</table>

**Underlying Prometheus metrics:**

The observability dashboard queries the following Prometheus metrics collected from `Kuadrant` and MaaS components:

**MaaS Prometheus metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>authorized_hits_total</code></p></td><td><p>Total number of tokens consumed. Labeled by subscription, model, and limitador_namespace. This metric is collected from <code>Limitador</code> and represents the actual token usage for successful requests.</p></td></tr>
<tr><td><p><code>authorized_calls_total</code></p></td><td><p>Total number of API requests made to models. Labeled by subscription and limitador_namespace. This metric counts all successful requests that passed rate limiting and authentication.</p></td></tr>
<tr><td><p><code>limited_calls_total</code></p></td><td><p>Total number of requests rejected due to rate limiting (HTTP 429 responses). Labeled by limitador_namespace. This metric indicates when users exceed their subscription token limits.</p></td></tr>
<tr><td><p><code>istio_request_duration_milliseconds_bucket</code></p></td><td><p>Request latency at the API gateway. Tagged with subscription dimension for performance analysis. This metric helps identify performance issues by subscription.</p></td></tr>
<tr><td><p><code>auth_server_authconfig_duration_seconds</code></p></td><td><p>Time spent in <code>Authorino</code> authentication and authorization. Labeled by authorization policy. This metric helps troubleshoot authentication performance.</p></td></tr>
</tbody>
</table>

!!! note
    The `user` label is disabled by default in MaaS metrics \(`captureUser: false`\). To enable per-user metrics collection, configure the `captureUser` setting in your `MaasTenantConfig`. The `model` label displays only on the `authorized_hits_total` metric due to Kuadrant wasm-shim limitations.

These metrics are scraped by Prometheus from the Limitador, Authorino, and gateway components. The observability dashboard aggregates and visualizes these metrics to provide usage insights for cost attribution and capacity planning.

**Per-tenant observability:**

In multitenant deployments, the `maas-api` instance for each tenant exposes Prometheus metrics with a `tenant_name` label, enabling per-tenant analysis of request rates, error rates, and latency.

**maas-api per-tenant Prometheus metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>maas_api_http_requests_total</code></p></td><td><p>Total number of HTTP requests processed by the per-tenant <code>maas-api</code> instance. Labeled by <code>tenant_name</code>, <code>method</code>, <code>path</code>, and <code>status</code>.</p></td></tr>
<tr><td><p><code>maas_api_http_request_duration_seconds</code></p></td><td><p>Histogram of HTTP request durations in seconds. Labeled by <code>tenant_name</code>, <code>method</code>, and <code>path</code>.</p></td></tr>
<tr><td><p><code>maas_api_key_validation_total</code></p></td><td><p>Total number of API key validation attempts. Labeled by <code>tenant_name</code> and <code>result</code>.</p></td></tr>
<tr><td><p><code>maas_api_token_mint_total</code></p></td><td><p>Total number of API key creation events. Labeled by <code>tenant_name</code>.</p></td></tr>
</tbody>
</table>

The default tenant uses `models-as-a-service` as its `tenant_name` label value.

To query per-tenant metrics, filter by the `tenant_name` label. The following PromQL examples show per-tenant request rate analysis:

```text
# Request rate for a specific tenant
rate(maas_api_http_requests_total{tenant_name="red-team"}[5m])

# Error rate by tenant
sum by (tenant_name) (rate(maas_api_http_requests_total{status=~"5.."}[5m]))
```

Multitenant observability includes three pillars:

Prometheus metrics
:   Per-tenant `maas-api` metrics with `tenant_name` labels, as described in the preceding table. The Grafana Per-Tenant Metrics dashboard provides a `$tenant` template variable for filtering metrics by tenant.

OTEL traces
:   When OTEL tracing is enabled, traces include span attributes for `tenant.name`, `tenant.namespace`, `gateway.name`, and `gateway.namespace`. OTEL tracing is disabled by default. To enable it, set the `OTEL_EXPORTER_OTLP_ENDPOINT` environment variable on the `maas-api` deployment.

Structured JSON logs
:   The `maas-api` structured JSON logs include `tenant_name`, `tenant_namespace`, `gateway_name`, and `gateway_namespace` fields in each log entry, enabling per-tenant log filtering.
