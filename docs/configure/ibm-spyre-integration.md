---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# IBM Spyre integration {#ibm-spyre-integration}

The IBM Spyre Operator integrates IBM Spyre accelerators directly into OpenShift AI workflows.

To enable IBM Spyre in OpenShift AI, you must perform the following tasks:

-   Install all necessary dependencies before you enable IBM Spyre accelerators in OpenShift AI.
-   Install the latest version of the IBM Spyre Operator from the software catalog.
-   After you install the IBM Spyre Operator, you must create an accelerator profile or hardware profile in OpenShift AI to expose IBM Spyre as an available accelerator resource for workloads.

!!! note
    To run `aiu-smi` in an OpenShift environment on IBM Power, use the command `oc exec <pod> — aiu-smi`, where `<pod>` is the pod starting with the model deployment name.

For more detailed guidance on configuring IBM Spyre accelerators for production-ready deployments, contact IBM support.

## Additional resources

-   [IBM Spyre for Power documentation on aiu-smi](https://www.ibm.com/docs/en/ibm-spyre-for-power?topic=cards-analyzing-aiu-system-metrics)
-   [IBM Spyre Operator catalog entry](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4?architecture=amd64)
-   [IBM Spyre Operator for IBM Power User’s Guide](https://github.com/ibm/spyre-operator-power-docs)
