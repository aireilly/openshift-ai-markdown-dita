---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Storage monitoring during training {#monitoring-storage-during-training}

Monitor local storage consumption on training pods during training runs to detect storage pressure before pods are evicted. Use oc `exec` with standard Linux commands \(df and du\) to inspect storage usage on individual pods.

```
# Check storage usage on a training pod
$ oc exec <pod-name> -- df -h /mnt/kubeflow-checkpoints

# Detailed breakdown by directory
$ oc exec <pod-name> -- du -h /mnt/kubeflow-checkpoints | sort -h | tail -20
```
