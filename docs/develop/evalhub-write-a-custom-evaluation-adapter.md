---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Write a custom evaluation adapter by using Python SDK {#evalhub-write-a-custom-evaluation-adapter}

An adapter translates EvalHub job requests into evaluation framework-specific commands. To write a custom adapter, install the EvalHub SDK with adapter dependencies and implement a single method.

## Prerequisites

-   You have Python 3.11 or later installed.
-   You have an evaluation framework that you want to integrate with EvalHub.
-   You have `podman` or another container build tool installed to package the adapter as a container image for cluster deployment.
-   Optional: You have tested the adapter in EvalHub local mode before packaging it as a UBI9 image. For more information, see [evalhub-run-evaluations-in-local-mode.md](evalhub-run-evaluations-in-local-mode.dita).

## Procedure

1.  Install the EvalHub SDK with the adapter extra:

    ```terminal
    $ pip install "eval-hub-sdk[adapter]"
    ```

2.  Create a class that extends `FrameworkAdapter` and implements `run_benchmark_job`:

    ```python
    from evalhub.adapter import FrameworkAdapter
    from evalhub.models import JobSpec, JobCallbacks, JobResults, JobStatusUpdate, JobPhase
    
    class MyAdapter(FrameworkAdapter):
        def run_benchmark_job(self, config: JobSpec, callbacks: JobCallbacks) -> JobResults:
            callbacks.report_status(JobStatusUpdate(
                phase=JobPhase.RUNNING_EVALUATION,
                message="Running evaluation"
            ))
    
            # Replace with your framework's evaluation function
            scores = run_my_framework(
                model_url=config.model.url,
                benchmark=config.benchmark_id,
                parameters=config.parameters
            )
    
            return JobResults(
                id=config.id,
                benchmark_id=config.benchmark_id,
                benchmark_index=config.benchmark_index,
                model_name=config.model.name,
                results=scores,
                num_examples_evaluated=len(scores),
                duration_seconds=self._get_duration()  # Implement to return elapsed seconds
            )
    ```

    The framework handles loading the job specification from the mounted `ConfigMap`, authenticating with the sidecar proxy container that communicates with the EvalHub server, and reporting results. Your adapter only needs to run the evaluation and return the results. For more information about the adapter and sidecar architecture, see [evalhub-architecture-overview.md\#](evalhub-architecture-overview.md).

3.  After you validate the adapter in local mode, package it as a Red Hat Universal Base Image 9 \(UBI9\) container image:

    1.  Create a `Containerfile` in your adapter directory:

        `Containerfile`

        ```dockerfile
        FROM registry.access.redhat.com/ubi9/python-312
        
        WORKDIR /app
        
        COPY requirements.txt .
        RUN pip install --no-cache-dir -r requirements.txt
        
        COPY main.py /app/main.py
        
        ENTRYPOINT ["python", "main.py"]
        ```

    2.  Build the image:

        ```terminal
        $ podman build -t quay.io/my-org/my-adapter:latest .
        ```

    3.  Push the image to a container registry:

        ```terminal
        $ podman push quay.io/my-org/my-adapter:latest
        ```

4.  Reference the image in the provider’s `runtime.k8s.image` field when registering the provider. See [evalhub-add-a-custom-provider-api.md\#](evalhub-add-a-custom-provider-api.md).

    The following tables describe the `JobSpec` and `JobCallbacks` interfaces available to your adapter.

    **JobSpec fields**

    <table>
    <thead>
    <tr><th>Field</th><th>Description</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>id</code></p></td><td><p>Unique job identifier.</p></td></tr>
    <tr><td><p><code>provider_id</code></p></td><td><p>Identifier of the provider that the benchmark belongs to.</p></td></tr>
    <tr><td><p><code>benchmark_id</code></p></td><td><p>Identifier of the benchmark to evaluate.</p></td></tr>
    <tr><td><p><code>benchmark_index</code></p></td><td><p>Index of this benchmark within the job.</p></td></tr>
    <tr><td><p><code>model</code></p></td><td><p>Model configuration, including <code>url</code> and <code>name</code>.</p></td></tr>
    <tr><td><p><code>parameters</code></p></td><td><p>Benchmark-specific parameters, for example <code>num_fewshot</code> or <code>limit</code>.</p></td></tr>
    <tr><td><p><code>num_examples</code></p></td><td><p>The number of examples to evaluate. When set to <code>None</code>, the adapter evaluates all examples.</p></td></tr>
    <tr><td><p><code>exports</code></p></td><td><p>Optional OCI artifact export specification.</p></td></tr>
    </tbody>
    </table>

    **JobCallbacks methods**

    <table>
    <thead>
    <tr><th>Method</th><th>Purpose</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>report_status(update)</code></p></td><td><p>Sends progress updates including the phase, message, and completed/total steps.</p></td></tr>
    <tr><td><p><code>create_oci_artifact(spec)</code></p></td><td><p>Pushes evaluation artifacts to an OCI registry.</p></td></tr>
    <tr><td><p><code>report_results(results)</code></p></td><td><p>Reports the final results to the EvalHub server. This method is called automatically if you return <code>JobResults</code>.</p></td></tr>
    </tbody>
    </table>
