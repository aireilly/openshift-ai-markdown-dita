---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Confidential model serving with KServe {#con_confidential_model_serving}

Confidential model serving protects the intellectual property of your machine learning models by keeping model weights encrypted except inside a hardware-based Trusted Execution Environment \(TEE\).

!!! important
    Confidential model serving is a Technology Preview feature in Red Hat OpenShift AI 3.6. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see Technology Preview support scope in the related links section.

## Protecting model intellectual property during serving {#user_goal .section}

Organizations that deploy proprietary or sensitive large language models need to protect model weights from unauthorized access throughout the model lifecycle. Even when deploying models on trusted infrastructure, there is a risk that cluster administrators, cloud providers, or compromised hosts could extract model weights from memory or storage.

Confidential model serving addresses this risk by ensuring that model weights remain encrypted at rest and in transit, and are decrypted only inside a hardware-verified Trusted Execution Environment after the workload passes remote attestation.

## How Red Hat OpenShift AI enables confidential model serving {#how_product_helps .section}

Red Hat OpenShift AI implements confidential model serving through KServe integration with the Confidential Containers \(CoCo\) framework. This approach provides the following benefits:

-   **Hardware-backed security:** Model weights are decrypted only inside a Trusted Execution Environment backed by Intel TDX or AMD SEV-SNP hardware technology.
-   **Attestation-based key release:** Decryption keys are released by the Key Broker Service \(KBS\) only after the serving pod passes remote attestation, ensuring the guest environment is unmodified.
-   **Host isolation:** The host operating system and cluster administrators cannot access decrypted model weights, as decryption occurs entirely within the isolated guest environment. For bare metal GPU deployments, confidential GPU technology provides additional protections for GPU-resident data.
-   **Encrypted storage \(bare metal\):** On bare metal deployments, model weights are stored on LUKS-encrypted block volumes with keys managed by Red Hat build of Trustee. Azure deployments use encrypted emptyDir volumes without LUKS.
-   **Familiar KServe workflow:** Deploy confidential models using standard `InferenceService` and `LLMInferenceService` custom resources with minimal additional configuration.

## Confidential serving components {#components .section}

Confidential model serving integrates the following components:

Red Hat OpenShift Sandboxed Containers
:   Runs serving pods inside a confidential guest environment on TEE-capable hardware.

Attestation Agent \(AA\)
:   Runs inside the confidential guest to collect hardware attestation evidence and submit it to the Key Broker Service for verification.

Confidential Data Hub \(CDH\)
:   Runs as an agent inside the confidential guest to fetch secrets and resources from the Key Broker Service after successful attestation.

Red Hat build of Trustee
:   Serves as the Key Broker Service \(KBS\) to verify attestation evidence submitted by the Attestation Agent and release registered decryption keys to CDH.

KServe storage-initializer
:   Downloads model artifacts and requests decryption keys from CDH to perform in-place decryption before starting the model server container.

RuntimeClass selection
:   Varies by deployment environment. Cloud VMs use peer pods with the `kata-remote` RuntimeClass. Bare metal runs the guest directly on the host TEE using `kata-cc` or variant RuntimeClass values such as `kata-cc-nvidia-gpu`.

## High-level workflow {#high_level_steps .section}

Confidential model serving requires the following components and configuration:

-   A cluster with the prerequisites for confidential workloads, including TEE-capable hardware and the required operators
-   Red Hat OpenShift Sandboxed Containers installed and configured for confidential containers
-   Red Hat build of Trustee deployed and configured as the Key Broker Service
-   Model artifacts encrypted using JWE format with the decryption key registered in Trustee
-   For bare metal deployments, a raw block volume provisioned for LUKS-encrypted model storage
-   An `InferenceService` or `LLMInferenceService` custom resource with confidential parameters enabled

The specific deployment steps vary depending on whether you are deploying on Azure cloud infrastructure or bare metal servers.

<related-links>
&#10;    <link format="markdown" href="prerequisites-for-confidential-model-serving.md" scope="local"/>&#10;    <link format="markdown" href="deploy-confidential-model-azure.md" scope="local"/>&#10;    <link format="dita" href="deploy-a-confidential-model-on-bare-metal.dita" scope="local"/>&#10;    <link format="html" href="https://access.redhat.com/support/offerings/techpreview" scope="external">&#10;      <linktext>Technology Preview Support Scope</linktext>&#10;    </link>&#10;  
</related-links>
