---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Prepare cluster infrastructure for model monitoring {#configuring-trustyai}

To configure model monitoring with TrustyAI for data scientists to use in OpenShift AI, a cluster administrator does the following tasks:

-   Configure monitoring for the model serving platform
-   Enable the TrustyAI component in the Red Hat OpenShift AI Operator
-   Configure TrustyAI to use a database, if you want to use your database instead of a PVC for storage with TrustyAI
-   Install the TrustyAI service on each project that contains models that the data scientists want to monitor
-   \(Optional\) Configure TrustyAI and KServe RawDeployment mode integration
