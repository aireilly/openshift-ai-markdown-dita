---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Intel Gaudi AI accelerator integration {#intel-gaudi-ai-accelerator-integration}

To accelerate your high-performance deep learning models, you can integrate Intel Gaudi AI accelerators into OpenShift AI. This integration enables your data scientists to use Gaudi libraries and software associated with Intel Gaudi AI accelerators through custom-configured workbench instances.

Intel Gaudi AI accelerators offer optimized performance for deep learning workloads, with the latest Gaudi 3 devices providing significant improvements in training speed and energy efficiency. These accelerators are suitable for enterprises running machine learning and AI applications on OpenShift AI.

Before you can enable Intel Gaudi AI accelerators in OpenShift AI, you must complete the following steps:

1.  Install the latest version of the Intel Gaudi Base Operator from the software catalog.
2.  Create and configure a custom workbench image for Intel Gaudi AI accelerators. A prebuilt workbench image for Gaudi accelerators is not included in OpenShift AI.
3.  Manually define and configure a hardware profile for each Intel Gaudi AI device in your environment.

Red Hat supports Intel Gaudi devices up to Intel Gaudi 3. The Intel Gaudi 3 accelerators, in particular, offer the following benefits:

-   Improved training throughput: Reduce the time required to train large models by using advanced tensor processing cores and increased memory bandwidth.
-   Energy efficiency: Lower power consumption while maintaining high performance, reducing operational costs for large-scale deployments.
-   Scalable architecture: Scale across multiple nodes for distributed training configurations.

Your OpenShift platform must support EC2 DL1 instances to use Intel Gaudi AI accelerators in an Amazon EC2 DL1 instance. You can use Intel Gaudi AI accelerators in workbench instances or model serving after you enable the accelerators, create a custom workbench image, and configure the hardware profile.

## Additional resources

-   [lspci\(8\) - Linux man page](https://linux.die.net/man/8/lspci)
-   [Amazon EC2 DL1 Instances](https://aws.amazon.com/ec2/instance-types/dl1/)
-   [Intel Gaudi AI Operator OpenShift installation](https://docs.habana.ai/en/latest/Installation_Guide/Additional_Installation/OpenShift_Installation/index.html)
-   [What version of the Kubernetes API is included with each OpenShift 4.x release?](https://access.redhat.com/solutions/4870701)
