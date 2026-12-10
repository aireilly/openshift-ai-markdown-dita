---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Confidential model serving reference {#ref_confidential_serving_reference}

Version compatibility matrix, discovery commands, and reference information for confidential model serving with KServe.

## Supported versions {#version_matrix .section}

Confidential model serving requires the following component versions:

| Component | Version | Notes |
|---|---|---|
| Red Hat OpenShift Container Platform | 4.22 or later | Must run on TEE-capable hardware \(Intel TDX or AMD SEV-SNP\) |
| Red Hat OpenShift Sandboxed Containers | 1.13.1 or later | Configured for confidential containers |
| Red Hat build of Trustee | 1.2.1 or later | Deployed as Key Broker Service \(KBS\) |
| Red Hat OpenShift AI | 3.6.0-EA.2 or later | Technology Preview feature |
| NVIDIA GPU Operator \(bare metal only\) | Latest supported version | Configured for confidential GPU \(CC\) mode |

**RuntimeClass requirements:**

-   **Bare metal \(CPU\):** `kata-cc`
-   **Bare metal \(GPU\):** `kata-cc-nvidia-gpu`
-   **Azure \(peer pods\):** `kata-remote`

!!! important
    Confidential model serving is a Technology Preview feature in Red Hat OpenShift AI 3.6. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\).

## Discovery commands {#discovery_commands .section}

Use the following commands to discover resource names and verify installation:

**RuntimeClass discovery:**

```
oc get runtimeclass
```

**Trustee configuration:**

```
# Get KbsConfig name
oc get kbsconfig -n trustee-operator-system

# View KbsConfig details
oc get kbsconfig -n trustee-operator-system -o yaml

# Check KBS pods
oc get pods -l app=kbs -n trustee-operator-system
```

**KServe configuration:**

```
# Get LLMInferenceServiceConfig presets
oc get llminferenceserviceconfig

# View confidential bare metal preset
oc get llminferenceserviceconfig | grep confidential-bare-metal

# Check DataScienceCluster status
oc get dsc,dsci

# Verify KServe is ready
oc get dsc -o jsonpath='{.items[0].status.conditions[?(@.type=="KserveReady")].status}'
```

**OpenShift Sandboxed Containers:**

```
# Check KataConfig
oc get kataconfig -A

# View OSC operator CSV
oc get csv -A | grep -iE 'sandboxed|kata'
```

**Red Hat OpenShift AI:**

```
# Check RHOAI operator
oc get csv -A | grep -iE 'rhods|opendatahub'

# View DataScienceCluster status
oc describe dsc
```

## Kata guest VM annotations {#confidential_vm_annotations .section}

Configure confidential guest VM resources using annotations on the `LLMInferenceService` or `InferenceService`:

| Annotation | Unit | Description |
|---|---|---|
| `io.katacontainers.config.hypervisor.default_memory` | MiB | Guest VM memory allocation. Must cover VM overhead, runtime dependencies, model size, and inference working memory. |
| `io.katacontainers.config.hypervisor.default_vcpus` | count | Number of virtual CPUs allocated to the guest VM. |

!!! tip
    Increase `default_memory` if the runtime image is large or the model requires significant memory. Start with 48-64 GiB for LLM workloads and adjust based on observed usage.

## Trustee resource ID format {#resource_id_format .section}

Trustee secrets are referenced using KBS resource IDs in the format:

```
kbs:///repository/type/tag
```

Common examples:

-   `kbs:///default/model-key/key` - Model artifact decryption key
-   `kbs:///default/kserve-luks-password/key` - LUKS disk passphrase \(bare metal\)
-   `kbs:///customer/my-model/key` - Custom repository for specific model

The resource ID must match the secret registered in the Trustee `KbsConfig` under `spec.kbsSecretResources`.
