---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub local mode {#evalhub-local-mode-overview}

EvalHub local mode runs the EvalHub Server and evaluation pipeline on a workstation without a Kubernetes or OpenShift cluster. Evaluation jobs run as subprocesses in your local Python environment, so you can develop and debug adapters and benchmark configurations before you deploy to OpenShift AI.

Use local mode when you want to complete the evaluation loop of define, measure, and iterate on a laptop or workstation. Typical use cases include the following:

-   Developing and testing Bring Your Own Framework \(BYOF\) adapters before packaging them as container images
-   Running evaluations against locally served models such as Ollama, llama.cpp, or vLLM
-   Iterating on benchmark configurations without cluster infrastructure
-   Debugging the end-to-end evaluation flow with direct access to adapter process logs

Local mode exposes the same REST API surface as cluster mode: the same endpoints, request bodies, and response schemas. The EvalHub SDK, CLI, and client code that you use locally also work against a cluster-deployed EvalHub instance. When you move from local mode to cluster mode, change the CLI `base_url` to the EvalHub route and use provider `runtime.k8s` configuration for containerized adapters.

**Local mode compared with cluster mode**

The following table summarizes how local mode differs from cluster mode.

<table>
<thead>
<tr><th>Aspect</th><th>Cluster mode</th><th>Local mode</th></tr>
</thead>
<tbody>
<tr><td><p>Job execution</p></td><td><p>Kubernetes Jobs with containers</p></td><td><p>Host subprocesses that run <code>runtime.local.command</code> through <code>sh -c</code></p></td></tr>
<tr><td><p>Authentication</p></td><td><p>Enabled and configurable</p></td><td><p>Disabled automatically</p></td></tr>
<tr><td><p>Multi-tenancy</p></td><td><p>Single-tenant or multitenant with the <code>X-Tenant</code> header</p></td><td><p>No tenant requirement</p></td></tr>
<tr><td><p>CORS</p></td><td><p>Disabled by default</p></td><td><p>Enabled</p></td></tr>
<tr><td><p>Sidecar proxy</p></td><td><p>Injected into job pods for authenticated callbacks and registry access</p></td><td><p>Not used, adapters call services directly</p></td></tr>
<tr><td><p>Init container</p></td><td><p>Downloads test data to <code>/test_data</code></p></td><td><p>Not used</p></td></tr>
<tr><td><p>Job scheduling with Red Hat build of Kueue</p></td><td><p>Supported through queue configuration</p></td><td><p>Ignored</p></td></tr>
<tr><td><p>Process isolation</p></td><td><p>Container sandbox per job</p></td><td><p>Shared host environment</p></td></tr>
<tr><td><p>Provider runtime configuration</p></td><td><p><code>runtime.k8s</code> with image, entrypoint, and resources</p></td><td><p><code>runtime.local</code> with command and optional environment variables</p></td></tr>
</tbody>
</table>

A provider definition can include both `runtime.local` and `runtime.k8s` sections so that the same YAML works in both modes.

**Local mode limitations**

Local mode supports single-user development on macOS, Linux, or Windows. It is not a substitute for a multitenant or high-availability cluster deployment. The following capabilities are out of scope for local mode:

-   Multi-container providers such as Kubeflow Pipelines or Argo-based workflows
-   EvalHub UI and BFF components; use the CLI and SDK
-   Enterprise authentication and authorization
-   High-availability or multi-node local deployment
-   GPU-accelerated local evaluation as a documented requirement

**Local job filesystem layout**

When you submit an evaluation job in local mode, the server writes a job specification and captures adapter process output under `/tmp/evalhub-jobs/`. For each benchmark, the layout is as follows:

```text
/tmp/evalhub-jobs/
└── <job_id>/
    └── <benchmark_index>/
        └── <provider_id>/
            └── <benchmark_id>/
                ├── meta/
                │   └── job.json
                └── jobrun.log
```

where:

1.  `<job_id>`:: Specifies the evaluation job identifier returned when you submit the job.
2.  `<benchmark_index>`:: Specifies the zero-based index of the benchmark within the job.
3.  `<provider_id>`:: Specifies the provider identifier.
4.  `<benchmark_id>`:: Specifies the benchmark identifier.
5.  `meta/job.json`:: Specifies the job specification that the adapter reads. The server also sets the `EVALHUB_JOB_SPEC_PATH` environment variable to the absolute path of this file.
6.  `jobrun.log`:: Specifies the stdout and stderr output from the adapter subprocess. Use this file when you debug failed evaluations.

## Additional resources

-   [Run evaluations in EvalHub local mode](#evalhub-run-evaluations-in-local-mode)
