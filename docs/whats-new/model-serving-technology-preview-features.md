---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model serving {#GUID-3accbfeb-ad50-4301-865d-2d3fea75baa7}

Model serving in Red Hat OpenShift AI includes the following technology preview features.

Multi-cluster model access across OpenShift AI clusters
:   Provider administrators can enroll multiple OpenShift AI clusters and expose model deployments on those clusters through one stable HTTPS entry endpoint. Requests route to an eligible cluster by geographic preference, priority, health, load, and latency, with failover when the preferred cluster is unavailable. Provider administrators also define Models-as-a-Service \(MaaS\) subscriptions once at the hub cluster and enforce model access and token limits across clusters, onboard organizations that sign in with their own identity provider, and query metrics and usage from all clusters. The feature does not deploy models across clusters.

    Organization administrators review the subscriptions and limits that apply to their organization and view usage aggregated across clusters.

    Organization users, who consume models as MaaS users, use their organization credentials and one API key to call models on any connected cluster and review their own usage. Token counts are best effort and are not billing or chargeback data.

Confidential model serving
:   Confidential model serving is available as a Technology Preview feature for InferenceService and LLMInferenceService deployments. You protect model intellectual property by keeping model weights encrypted at rest and in transit. Decryption occurs inside a hardware-isolated Trusted Execution Environment \(TEE\) after the system cryptographically attests the serving pod.

Audio watermarking for generated speech \(Technology Preview\)
:   You can add an inaudible, machine-readable AudioSeal watermark to speech that text-to-speech models generate on the vLLM-Omni runtime. Watermarking is off by default, applies only to generated audio, and does not apply to image or video output. Standalone Red Hat AI Inference deployments support watermarking through a runtime argument when you start the vLLM-Omni server. The default vLLM-Omni ServingRuntime in Red Hat OpenShift AI does not expose a supported setting for this argument.

    This feature is a Technology Preview. vLLM-Omni does not provide a detection or verification workflow, and a watermark does not by itself demonstrate legal compliance. For more information, see the vLLM-Omni runtime configuration reference in the Deploy multimodal models with Red Hat AI Inference guide.
