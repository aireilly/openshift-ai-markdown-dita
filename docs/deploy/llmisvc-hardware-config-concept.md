---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Hardware configurations for LLMInferenceService {#llmisvc-hardware-config-concept}

An `LLMInferenceServiceConfig` is a reusable set of serving settings. An `LLMInferenceService` selects one by name to get the runtime image, the environment variables, and the pod placement settings for a particular AI accelerator.

Red Hat OpenShift AI provides configurations for supported AI accelerators. Configs vary by release and cluster and can set the model image, container variables, resources, node selector, router, or scheduler. Check the available hardware configurations in the cluster by running the following command:

```bash
$ oc get llminferenceserviceconfig -A
```

Each configuration sets the productized vLLM image for the hardware and the environment variables that the runtime needs on that hardware.

An `LLMInferenceService` uses a configuration name in its `spec.baseRefs` list. For example, a cluster might provide a CPU config named `v3-6-0-kserve-config-llm-template-cpu`:

```yaml
spec:
  baseRefs:
    - name: v3-6-0-kserve-config-llm-template-cpu
```

The name depends on the installed release and cluster. A listed config describes serving settings. It does not show which nodes have the hardware or whether they have enough capacity for the model.
