---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Requirements for connected environments {#requirements-for-openshift-ai-self-managed}

Your connected environment must meet the following platform and network requirements before you install Red Hat OpenShift AI.

Platform subscriptions
:   If you want to install OpenShift AI in a Red Hat-managed cloud environment, you must have a subscription for one of the following platforms:

-   Red Hat OpenShift Dedicated on Amazon Web Services \(AWS\) or Google Cloud Platform \(GCP\)
-   Red Hat OpenShift Service on Amazon Web Services \(ROSA classic\)
-   Red Hat OpenShift Service on Amazon Web Services with hosted control planes \(ROSA HCP\)
-   Microsoft Azure Red Hat OpenShift
-   Red Hat OpenShift Kubernetes Engine \(OKE\)

Supported OpenShift versions
:   The following OpenShift versions are supported for installing OpenShift AI:

-   OpenShift Container Platform 4.19 to 4.20. See *OpenShift Container Platform installation overview*.
    -   To deploy models by using Distributed Inference with llm-d, your cluster must be running version 4.20 or later.
-   OpenShift Dedicated 4. See *Creating an OpenShift Dedicated cluster*.
-   ROSA classic 4. See *Install ROSA classic clusters*.
-   ROSA HCP 4. See *Install ROSA with HCP clusters*.
-   OpenShift Kubernetes Engine \(OKE\). See *About OpenShift Kubernetes Engine*.

Internet access
:   Along with internet access, the following domains must be accessible during the installation of OpenShift AI:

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

## Additional resources

-   [OpenShift Container Platform installation overview](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/installation_overview/ocp-installation-overview)
-   [Creating an OpenShift Dedicated cluster](https://docs.redhat.com/en/documentation/openshift_dedicated/4/html/getting_started/osd-getting-started#osd-getting-started-create-cluster)
-   [Install ROSA classic clusters](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws_classic_architecture/4/html/install_rosa_classic_clusters/index)
-   [Install ROSA with HCP clusters](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/install_rosa_with_hcp_clusters/index)
