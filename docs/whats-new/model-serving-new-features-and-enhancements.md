---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model serving new features and enhancements {#GUID-af3d22cf-3ffc-4354-836f-367cc6247392}

Model serving in Red Hat OpenShift AI 3.6 GA includes the following New Features and Enhancements

Shared persistent storage for model-cache weights
:   You can configure a namespace-scoped model cache to store imported model weights on a persistent volume claim \(PVC\) that serving workloads share. This avoids downloading and storing a separate copy of the model weights on each node. To use shared storage, set the `pvcRef` field in the `LocalModelNamespaceCache` resource. The PVC must be in the same namespace, support `ReadWriteMany`, and provide enough capacity for the model weights. Shared storage is an alternative to configuring node groups for the cache.
