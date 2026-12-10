---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Requirements for disconnected environments {#disconnected-requirements-for-openshift-ai-self-managed}

Your disconnected environment must meet the following platform, mirroring, and network requirements before you install Red Hat OpenShift AI.

Supported OpenShift versions
:   The following OpenShift versions are supported for installing OpenShift AI:

-   OpenShift Container Platform 4.19 to 4.20. See *Installing a cluster in a disconnected environment*.
    -   To deploy models by using Distributed Inference with llm-d, your cluster must be running version 4.20 or later.
-   OpenShift Kubernetes Engine \(OKE\). See *About OpenShift Kubernetes Engine*.

After installing the cluster, configure the Cluster Samples Operator as described in *Configuring Samples Operator for a restricted cluster*.

Internet access on the mirroring machine
:   The following domains must be accessible from the mirroring machine so that you can mirror images required for the OpenShift AI installation:

-   `cdn.redhat.com`
-   `subscription.rhn.redhat.com`
-   `registry.access.redhat.com`
-   `registry.redhat.io`
-   `quay.io`

For environments that build or customize CUDA-based images using NVIDIA base images, or that directly pull artifacts from the NVIDIA NGC catalog, the following domains must also be accessible:

-   `ngc.download.nvidia.cn`
-   `developer.download.nvidia.com`

!!! note
    Access to these NVIDIA domains is not required for standard OpenShift AI installations. The CUDA-based container images used by OpenShift AI are prebuilt and hosted on the Red Hat registry at `registry.redhat.io`.

Image mirroring
:   -   For disconnected environments, you must mirror all required images to your private registry before installing OpenShift AI. See *Mirroring images to a private registry for a disconnected installation* for details.

Object storage connectivity
:   -   Object storage must be reachable from the OpenShift cluster and deployed within the same disconnected network.

OpenShell on a restricted network
:   If you plan to deploy the OpenShell Technology Preview, review the [OpenShell installation prerequisites for a restricted network](openshell-installation-prerequisites-for-a-restricted-network.md) before you prepare your image set. You install OpenShell separately from the Red Hat OpenShift AI Operator. Check access to the required images, Helm charts, PostgreSQL database, and identity provider.

## Additional resources

-   [Installing a cluster in a disconnected environment](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/installing-disconnected-environments)
-   [Configuring Samples Operator for a restricted cluster](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/images/configuring-samples-operator#samples-operator-restricted-network-install)
-   [Mirroring images to a private registry for a disconnected installation](mirroring-images-to-a-private-registry-for-a-disconnected-installation.md)
