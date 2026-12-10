---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Storage characteristics of training strategies {#storage-characteristics-of-training-strategies}

Compare the storage characteristics of FSDP, DDP, and DeepSpeed ZeRO-3 distributed training strategies to plan checkpoint storage capacity and understand performance tradeoffs. Each distributed training strategy has different storage characteristics :

Fully Sharded Data Parallel \(FSDP\)
:   This strategy features predictable consolidation peaks of two times the final checkpoint size, even checkpoint distribution across pods, and the fastest observed upload and download speeds in internal benchmarks \(479 MB/s download and 68 MB/s upload\). FSDP is generally the most straightforward strategy for storage planning.

Distributed Data Parallel \(DDP\)
:   This strategy is suitable for smaller models but creates uneven storage distribution. Only rank-0 saves checkpoints and the final model, so the rank-0 pod requires more storage capacity than worker pods.

DeepSpeed Zero Redundancy Optimizer \(ZeRO\) -3
:   This strategy enables training very large models with parameter-efficient methods such as Low-Rank Adaptation \(LoRA\), but has significant consolidation peaks \(up to 42.5 times the final checkpoint size\) that require additional storage planning.
