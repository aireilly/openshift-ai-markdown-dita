---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Checkpoint consolidation peaks {#checkpoint-consolidation-peaks}

During checkpoint saves, the underlying training framework temporarily requires additional storage to consolidate model state before writing the final checkpoint files. This temporary spike is the most common cause of pod eviction due to storage pressure.

<table>
<thead>
<tr><th>Strategy</th><th>Steady-state checkpoint</th><th>Consolidation peak</th><th>Peak multiplier</th></tr>
</thead>
<tbody>
<tr><td><p>DDP</p></td><td><p>~45 GB</p></td><td><p>~90 GB</p></td><td><p>2x</p></td></tr>
<tr><td><p>FSDP</p></td><td><p>21 GB</p></td><td><p>42 GB</p></td><td><p>2x</p></td></tr>
<tr><td><p>DeepSpeed ZeRO-3</p></td><td><p>1.6 GB</p></td><td><p>68 GB</p></td><td><p>42.5x</p></td></tr>
</tbody>
</table>

DeepSpeed ZeRO-3 has the largest consolidation peaks. A checkpoint that is only 1.6 GB in its final form can require up to 68 GB of temporary storage during the save operation. If you provision storage based on the steady-state checkpoint size alone, pods might be evicted during checkpoint operations.
