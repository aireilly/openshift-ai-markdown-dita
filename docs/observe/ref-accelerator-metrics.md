---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Accelerator metrics {#ref-accelerator-metrics}

Track metrics on your accelerators to ensure the health of the hardware.

NVIDIA GPU utilization
:   Tracks the percentage of time the GPU is actively processing tasks, indicating GPU workload levels.

    *Query*

    ```bash
    DCGM_FI_DEV_GPU_UTIL{instance=~"$instance", gpu=~"$gpu"}
    ```

NVIDIA GPU memory utilization
:   Compares memory usage against free memory, which is critical for identifying memory bottlenecks in GPU-heavy workloads.

    *Query*

    ```bash
    DCGM_FI_DEV_POWER_USAGE{instance=~"$instance", gpu=~"$gpu"}
    ```

    *Sum*

    ```bash
    sum(DCGM_FI_DEV_POWER_USAGE{instance=~"$instance", gpu=~"$gpu"})
    ```

NVIDIA GPU temperature
:   Ensures the GPU operates within safe thermal limits to prevent hardware degradation.

    *Query*

    ```bash
    DCGM_FI_DEV_GPU_TEMP{instance=~"$instance", gpu=~"$gpu"}
    ```

    *Avg*

    ```bash
    avg(DCGM_FI_DEV_GPU_TEMP{instance=~"$instance", gpu=~"$gpu"})
    ```

NVIDIA GPU throttling
:   GPU throttling occurs when the GPU automatically reduces the clock to avoid damage from overheating.

    You can access the following metrics to identify GPU throttling:

    -   **GPU temperature**: Monitor the GPU temperature. Throttling often occurs when the GPU reaches a certain temperature, for example, 85-90°C.
    -   **SM clock speed**: Monitor the core clock speed. A significant drop in the clock speed while the GPU is under load indicates throttling.
