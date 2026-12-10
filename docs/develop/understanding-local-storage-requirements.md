---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Local storage requirements {#understanding-local-storage-requirements}

When using S3 checkpointing, each pod writes checkpoints to local emptyDir storage before uploading them to S3. Storage usage fluctuates during training, with temporary spikes during checkpoint consolidation. Provision local storage to handle peak usage rather than average usage, to avoid pod eviction due to storage pressure.

Storage usage follows this general pattern:

-   **Normal operation**: Storage holds the model cache and any locally retained checkpoints.
-   **Checkpoint save spike**: Storage temporarily increases during checkpoint consolidation. This increase is most pronounced for DeepSpeed ZeRO-3, where temporary consolidation storage can be up to 42.5 times the final checkpoint size.
-   **Training end**: The SDK writes final model artifacts to local storage before uploading them to S3.

The following tables show storage measurements from internal benchmarks. Your actual storage requirements can vary depending on your model, precision, training strategy, and dataset. Use these figures as a starting point for capacity planning and validate with with testing against your own workload.

**Observed peak local storage per pod**

<table>
<thead>
<tr><th>Strategy</th><th>Model size</th><th>Training type</th><th>Observed peak per pod</th></tr>
</thead>
<tbody>
<tr><td><p>DDP</p></td><td><p>8B</p></td><td><p>Full fine-tuning</p></td><td><p>Up to 200 GB (rank-0) / 150 GB (workers)</p></td></tr>
<tr><td><p>FSDP</p></td><td><p>7B</p></td><td><p>Full fine-tuning</p></td><td><p>Up to 200 GB</p></td></tr>
<tr><td><p>DeepSpeed ZeRO-3</p></td><td><p>70B</p></td><td><p>LoRA</p></td><td><p>Up to 150 GB</p></td></tr>
</tbody>
</table>

**Storage breakdown by component \(measured\)**

<table>
<thead>
<tr><th>Component</th><th>DDP (8B)</th><th>FSDP (7B)</th><th>DeepSpeed (70B LoRA)</th></tr>
</thead>
<tbody>
<tr><td><p>Base cache (model download)</p></td><td><p>~25 GB</p></td><td><p>23 GB</p></td><td><p>6 GB</p></td></tr>
<tr><td><p>Checkpoint download (resume)</p></td><td><p>~45 GB</p></td><td><p>21 GB</p></td><td><p>2.4 GB</p></td></tr>
<tr><td><p>Local checkpoints</p></td><td><p>~90 GB</p></td><td><p>84 GB</p></td><td><p>16 GB</p></td></tr>
<tr><td><p>Consolidation peak (temporary)</p></td><td><p>~90 GB</p></td><td><p>42 GB</p></td><td><p>68 GB</p></td></tr>
<tr><td><p>Final model</p></td><td><p>15 GB</p></td><td><p>21 GB</p></td><td><p>67 GB</p></td></tr>
<tr><td><p>Safety buffer</p></td><td><p>~10 GB</p></td><td><p>10.7 GB</p></td><td><p>11 GB</p></td></tr>
</tbody>
</table>
