---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# PVC and S3 checkpoint storage comparison {#pvc-and-s3-checkpoint-storage-comparison}

Compare PVC and S3 checkpoint storage backends across setup complexity, multi-node support, capacity, portability, cost, and JIT checkpointing to choose the option that best fits your environment.

<table>
<thead>
<tr><th>Consideration</th><th>PVC</th><th>S3</th></tr>
</thead>
<tbody>
<tr><td><p><b>Setup complexity</b></p></td><td><p>Simpler. Mount a PersistentVolumeClaim directly to the training pods.</p></td><td><p>Complex. Requires an S3-compatible storage service and credentials.</p></td></tr>
<tr><td><p><b>Multi-node training</b></p></td><td><p>Requires a <code>ReadWriteMany</code>(RWX) storage class, which might not be available in all clusters.</p></td><td><p>Works with any cluster. Each pod uploads independently using local <code>emptyDir</code> storage.</p></td></tr>
<tr><td><p><b>Storage capacity</b></p></td><td><p>Limited by PVC size, which must be provisioned in advance.</p></td><td><p>Scales with bucket capacity. You do not need to size storage in advance.</p></td></tr>
<tr><td><p><b>Checkpoint portability</b></p></td><td><p>Tied to the specific cluster and namespace.</p></td><td><p>Portable. Checkpoints are accessible from any cluster and can be shared with collaborators.</p></td></tr>
<tr><td><p><b>Cost</b></p></td><td><p>Pay for persistent block storage continuously, even when no training jobs are running.</p></td><td><p>Pay for storage used and data transfer. Lifecycle policies can manage costs.</p></td></tr>
<tr><td><p><b>JIT checkpointing</b></p></td><td><p>Supported. The SDK saves training state directly to the PVC.</p></td><td><p>Supported. The SDK saves training state to local storage, then uploads it to S3.</p></td></tr>
</tbody>
</table>
