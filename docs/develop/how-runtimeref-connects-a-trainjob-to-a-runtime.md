---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# How runtimeRef connects a TrainJob to a runtime {#how-runtimeref-connects-a-trainjob-to-a-runtime}

In your `TrainJob` resource, you reference a runtime using the `runtimeRef` field. This field specifies the name and kind of the runtime to use:

```
spec:
 runtimeRef:
   name: torch-distributed
   kind: ClusterTrainingRuntime
```

where:

`kind`
:   -   `ClusterTrainingRuntime` A cluster-scoped runtime available to all projects. These are the pre-built runtimes provided by Red Hat OpenShift AI.
-   `TrainingRuntime` A namespace-scoped runtime that you create in your own project. See **Creating a custom TrainingRuntime resource** below for details.
