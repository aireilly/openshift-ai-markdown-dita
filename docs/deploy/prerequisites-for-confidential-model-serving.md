---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Prerequisites for confidential model serving {#con_prerequisites_confidential_serving}

To deploy confidential models, your OpenShift cluster must have the required hardware capabilities, operators, and security components installed and configured.

## Required components {#prerequisites_list .section}

Confidential model serving requires the following components:

TEE-capable hardware
:   Your OpenShift cluster must run on nodes capable of running confidential workloads. Supported hardware includes:

    -   Intel TDX \(Trust Domain Extensions\)
    -   AMD SEV-SNP \(Secure Encrypted Virtualization - Secure Nested Paging\)

Red Hat OpenShift Sandboxed Containers Operator
:   The OpenShift Sandboxed Containers Operator must be installed and configured for confidential containers. For installation and configuration instructions, see the related links section.

Confidential RuntimeClass
:   A confidential RuntimeClass must be available on the cluster. The specific RuntimeClass depends on your deployment environment:

    -   **Cloud VMs \(Azure\):** `kata-remote` for peer pods
    -   **Bare metal:** `kata-cc` or `kata-cc-nvidia-gpu` for direct TEE execution

Red Hat build of Trustee
:   Trustee must be deployed and configured as the Key Broker Service \(KBS\) with attestation policies that match your hardware and host configuration. For deployment instructions, see the related links section.

Red Hat OpenShift AI 3.6 or later
:   Red Hat OpenShift AI must be installed on the cluster with KServe enabled.

NVIDIA GPU Operator \(bare metal only\)
:   For bare metal deployments, the NVIDIA GPU Operator must be installed and configured with confidential GPU \(CC\) mode enabled. The GPU must be available as a confidential GPU resource \(for example, `nvidia.com/pgpu` or the current resource name\). GPU attestation and NVIDIA Remote Attestation Service \(NRAS\) integration must be configured if required by your security policies.

Model storage
:   Your encrypted model artifacts must be stored in a location reachable by the confidential workload, such as S3-compatible object storage.

Storage credentials
:   A ServiceAccount must be bound to a secret containing object storage credentials for accessing model artifacts.

Registry pull secrets \(for private registries\)
:   If your model server runtime image is stored in a private registry, you must configure `imagePullSecrets` for confidential pods. Guest-pull downloads container images inside the confidential guest, which requires registry authentication credentials to be available within the TEE. Create a docker-registry secret and reference it in the pod specification or link it to the ServiceAccount.

Encrypted model artifacts
:   Model artifacts must be encrypted using JWE \(JSON Web Encryption\) Compact Serialization format with `A256GCM` content encryption. The wrapping key must be a symmetric \(`oct`\) JWK registered with Trustee.

    !!! note
        Model artifacts must be stored in S3-compatible object storage. The `oci://` and `pvc://` storage URI schemes are not supported when `confidential.enabled: true`.

## Verification checklist {#verification_checklist .section}

Before deploying confidential models, verify that OpenShift Sandboxed Containers and Trustee are correctly installed and configured.

**Verify OpenShift Sandboxed Containers:**

```
# Check that the KataConfig is ready
oc get kataconfig -A

# Verify RuntimeClasses are available
oc get runtimeclass

# For bare metal, verify kata-cc or kata-cc-nvidia-gpu
# For Azure, verify kata-remote

# Check OSC operator status
oc get csv -n openshift-sandboxed-containers-operator | grep sandboxed
```

**Verify Trustee:**

```
# Check Trustee deployment
oc get deployment -n trustee-operator-system

# Verify KBS pods are running
oc get pods -l app=kbs -n trustee-operator-system

# Check KbsConfig
oc get kbsconfig -n trustee-operator-system

# Verify KBS URL and TLS configuration
oc get kbsconfig -n trustee-operator-system -o yaml | grep -A5 kbsConfigMapName
```

**Verify attestation policies:**

-   For Intel TDX: Confirm that TDX reference values match your hardware configuration
-   For AMD SEV-SNP: Confirm that SNP attestation policies are configured for your CPU model
-   Verify initdata configuration if using custom init data for the guest environment

**Test attestation:**

Deploy a test confidential container to verify that attestation works end to end. A successful attestation test confirms that:

-   The confidential RuntimeClass is functional
-   Trustee can verify attestation evidence from the guest
-   The Key Broker Service releases secrets to attested workloads

If attestation fails, the Key Broker Service will not release decryption keys, and your confidential model deployment will fail to start.

## Runtime image size constraints {#runtime_image_constraints .section}

Confidential containers use guest-pull to unpack container images inside the confidential guest's ephemeral root filesystem. This filesystem has limited space \(typically a few gigabytes\). Large serving runtime images that install dependencies at startup \(such as vLLM, MLServer with pip dependencies, or other runtimes with extensive package installations\) can exceed available guest disk space and fail with "No space left on device" errors.

Supported approaches:

-   Use prebuilt runtime images with all dependencies included in the image layers \(no pip install at container start\)
-   Keep runtime images small and self-contained
-   If your deployment supports it, increase guest memory and ephemeral disk allocation using Kata annotations such as `io.katacontainers.config.hypervisor.default_memory`

!!! important
    Model decryption occurs after guest-pull completes. If the runtime image fails to unpack due to insufficient guest disk space, the deployment will fail before the model is served, even if model decryption succeeded.

**Model size guidance:**

-   Tested and verified: Models up to approximately 1.5 GiB encrypted size \(such as Qwen2-0.6B\)
-   Larger models may work depending on guest memory allocation and runtime image size
-   Total guest memory must accommodate: VM overhead \+ runtime dependencies \+ model size \+ inference working memory

!!! tip
    For larger models, increase guest memory using Kata annotations: `io.katacontainers.config.hypervisor.default_memory` \(in MiB\).

## Key management requirements {#key_management .section}

You must register decryption keys with Trustee before deploying confidential models. The required keys depend on your deployment environment:

-   **Model artifact decryption key:** Required for all deployments. This key decrypts the encrypted model files downloaded from object storage. Register this key with a resource ID such as `kbs:///default/model-key/key`.
-   **LUKS disk passphrase \(bare metal only\):** Required for bare metal deployments. This passphrase encrypts the raw block volume used to store decrypted model weights. By default, KServe looks for this key at `kbs:///default/kserve-luks-password/key`.

!!! important
    Keys are referenced by resource ID, not stored as plaintext in Kubernetes resources. The Key Broker Service releases keys only to attested workloads running inside a Trusted Execution Environment.

## Additional resources

-   [Deploying Red Hat build of Trustee for workloads running on bare-metal servers](https://docs.redhat.com/en/documentation/openshift_sandboxed_containers/1.13/html/deploying_red_hat_build_of_trustee_for_workloads_running_on_bare-metal_servers/index)
-   [Deploying Red Hat build of Trustee for workloads running on Microsoft Azure](https://docs.redhat.com/en/documentation/openshift_sandboxed_containers/1.13/html/deploying_red_hat_build_of_trustee_for_workloads_running_on_microsoft_azure/index)
-   [Deploying confidential containers on Microsoft Azure](https://docs.redhat.com/en/documentation/openshift_sandboxed_containers/1.13/html/deploying_confidential_containers_on_microsoft_azure/index)
-   [Deploying confidential containers on bare-metal servers](https://docs.redhat.com/en/documentation/openshift_sandboxed_containers/1.13/html/deploying_confidential_containers_on_bare-metal_servers/index)
