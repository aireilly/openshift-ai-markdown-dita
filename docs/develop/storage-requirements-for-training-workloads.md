---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Storage requirements for training workloads {#storage-requirements-for-training-workloads}

Estimate per-pod local storage requirements for training workloads using a formula that accounts for model cache, checkpoint downloads, consolidation peaks, and final model storage. Example calculations are provided for DDP, FSDP, and DeepSpeed ZeRO-3 strategies.

Use the following formula to estimate per-pod local storage requirements:

```
Per-pod storage = base_cache + checkpoint_download + (N x checkpoint_size) + consolidation_peak + final_model + safety_buffer
```

where:

`N`
:   is the value of save\_total\_limit in your training arguments.

Example calculations based on benchmark data
:   -   **DDP \(rank-0, 8B full fine-tuning\)**: 25 \+ 45 \+ \(2 x 45\) \+ 90 \+ 15 \+ 10 = 275 GB. With sequential cleanup, approximately 200 GB.
-   **FSDP \(7B full fine-tuning\)**: 23 \+ 21 \+ \(4 x 21\) \+ 42 \+ 21 \+ 9 = 200 GB.
-   **DeepSpeed ZeRO-3 \(70B LoRA\)**: 6 \+ \(10 x 1.6\) \+ 68 \+ 67 \+ 11 = 168 GB. With sequential cleanup, approximately 150 GB.

Sequential cleanup automatically removes old checkpoints as new ones are controlled by `save_total_limit` parameter, resulting in the lower storage estimates above. Full calculations show worst case if cleanup does not occur.

!!! note
    These estimates assume specific benchmark configurations. Run a short test with your own model and configuration to validate storage requirements before starting long training runs.
