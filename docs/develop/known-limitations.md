---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Known limitations {#known-limitations}

The following limitations apply to model checkpointing with Kubeflow Trainer v2 on Red Hat OpenShift AI.

-   Training pods do not share a model cache, so when downloading pre-trained models \(for example, from Hugging Face Hub\) each pod downloads the entire model independently. Training pods must therefore have enough local or mounted storage to hold the entire downloaded model. For example, a 70B parameter model in BF16 precision will use approximately 140 GB storage in model cache per pod.
-   TorchElastic enforces a default graceful shutdown period that might be insufficient for checkpointing very large models. If JIT checkpoint operations do not complete within this period, the checkpoint might be incomplete.
