---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Shared storage and PVC paths for draft model training {#shared-storage-and-pvc-paths}

Learn how PVC URIs identify shared storage for draft model training jobs, why mount paths differ between the workbench and job pods, and which claim rules to follow.

## PVC URI syntax {.section}

Trainer arguments use a PVC URI, not a filesystem path. The form is `pvc://claim/path`, where *claim* is the PVC claim name and *path* is a directory or file below the claim's root.

For example, with a claim named `shared`, set the output directory as follows:

```python
output_dir="pvc://shared/speculator/run-01"
```

The SDK mounts the claim in the TrainJob automatically.

## Workbench and job mount paths differ {.section}

The path inside the job can differ from the mount path that appears in the workbench. In JupyterLab, the example claim appears under a path such as `/opt/app-root/src/shared/`. That workbench path is useful for inspecting files, but it is not a trainer argument.

Never use the workbench path in trainer arguments. Use the PVC URI for every data, hidden-state, input, and output path. For example, use `pvc://shared/speculator/run-01` and not `/opt/app-root/src/shared/speculator/run-01`.

## Rules for claims and paths {.section}

-   For the examples in this guide, use the same claim in every PVC URI, including model, dataset, input, and output paths. An external vLLM service that writes hidden states must mount that same claim.
-   Use the parent directory that contains the extraction outputs when a later stage expects the whole set. For example, set `data_path` to the output directory and `hidden_states_path` to its `hidden_states/` subdirectory.
-   Do not replace a PVC URI with a local filesystem path. A local path is resolved inside the pod and does not point to the shared claim.

!!! important
    Use one PVC claim for paths expressed as PVC URIs.

## Common path mistakes {.section}

**Path mistakes and corrections**

| Mistake | Correction |
|---|---|
| `/opt/app-root/src/shared/speculator/run-01` | `pvc://shared/speculator/run-01` |
| `pvc://shared/speculator/run-01/hidden_states` for `data_path` | Use the parent directory for `data_path`, and the `hidden_states/` subdirectory for `hidden_states_path`. |
| PVC URIs that point to three different claims | Use the same claim in each PVC URI. |

## Additional resources

-   [Create a workbench with shared storage](create-a-workbench-with-shared-storage.md)
-   [Draft model training output artifacts](draft-model-training-output-artifacts.md)
