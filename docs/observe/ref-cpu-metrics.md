---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# CPU metrics {#ref-cpu-metrics}

You can track metrics on your CPU to ensure the health of the hardware.

CPU utilization
:   Tracks CPU usage to identify workloads that are CPU-bound.

    *Query*

    ```bash
    sum(rate(container_cpu_usage_seconds_total{namespace="$namespace", pod=~"$model_name.*"}[5m])) by (namespace)
    ```

CPU-GPU bottlenecks
:   A combination of CPU throttling and GPU usage metrics to identify resource allocation inefficiencies. The following table outlines the combination of CPU throttling and GPU utilizations, and what these metrics mean for your environment:

    <table>
    <thead>
    <tr><th>CPU throttling</th><th>GPU utilization</th><th>Meaning</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Low</p></td><td><p>High</p></td><td><p>System well-balanced. GPU is fully used without CPU constraints.</p></td></tr>
    <tr><td><p>High</p></td><td><p>Low</p></td><td><p>CPU resources are constrained. The CPU is unable to keep up with the GPU’s processing demands, and the GPU may be underused.</p></td></tr>
    <tr><td><p>High</p></td><td><p>High</p></td><td><p>Workload is increasing for both CPU and GPU, and you might need to scale up resources.</p></td></tr>
    </tbody>
    </table>

    *Query*

    ```bash
    sum(rate(container_cpu_cfs_throttled_seconds_total{namespace="$namespace", pod=~"$model_name.*"}[5m])) by (namespace)
    avg_over_time(DCGM_FI_DEV_GPU_UTIL{instance=~"$instance", gpu=~"$gpu"}[5m])
    ```
