---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub architecture overview {#evalhub-architecture-overview}

In OpenShift AI, the Evalhub evaluates large language models \(LLMs\). Understand its core components and data flow to effectively manage, monitor, and optimize your AI model evaluation processes.

When you submit an evaluation job, EvalHub follows this workflow:

1.  The client submits a job through the REST API, SDK, or CLI.
2.  The server validates the request, resolves benchmarks, and persists the job with a status of `pending`.
3.  The runtime creates a Kubernetes Job for each benchmark. Each Job pod contains two containers:
    -   The **adapter** container runs the evaluation framework. Adapters are provider-specific container images that implement a standard interface, translating the job specification into the evaluation framework-specific invocations and returning structured results.
    -   The **sidecar proxy** container authenticates to the EvalHub server using a `ServiceAccount` token and forwards status events and results from the adapter. The sidecar also proxies authenticated requests to MLflow and OCI registries when configured. This design keeps credentials out of the adapter container, which can run custom user-provided code.
4.  The adapter runs the evaluation and reports status events back to EvalHub through the sidecar.
5.  The server aggregates and stores the results. If MLflow integration is enabled, the server also logs the results to MLflow.

In local mode, EvalHub runs the same REST API on a workstation and executes evaluation jobs as host subprocesses instead of Kubernetes Jobs. There is no sidecar proxy, init container, or Red Hat build of Kueue scheduling. Providers use `runtime.local` to define the adapter command. Local mode includes a comparison with cluster mode and uses the `/tmp/evalhub-jobs/` filesystem layout.

<related-links>
&#10;    <link format="dita" href="evalhub-run-evaluations-in-local-mode.dita" scope="local"/>&#10;  
</related-links>
