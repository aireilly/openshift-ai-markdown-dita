---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Component requirements for OpenShift AI {#component-requirements-for-openshift-ai-self-managed}

Meet the requirements for the Red Hat OpenShift AI components and capabilities that you plan to use.

Workbenches \(`workbenches`\)
:   -   To use a custom workbench namespace, create the namespace before installing the OpenShift AI Operator. See *Configure custom namespaces*.

AI Pipelines \(`aipipelines`\)
:   -   To store your pipeline artifacts in an S3-compatible object storage bucket so that you do not consume local storage, configure write access to your S3 bucket on your storage account.
-   If your cluster is running in FIPS mode, any custom container images for data science pipelines must be based on UBI 9 or RHEL 9. This ensures compatibility with FIPS-approved pipeline components and prevents errors related to mismatched OpenSSL or GNU C Library \(glibc\) versions.
-   To use your own Argo Workflows instance, after installing the OpenShift AI Operator, see *Configure pipelines with your own Argo Workflows instance*.

Kueue-based workloads \(`kueue`, `ray`, `trainingoperator`\)
:   -   Install the Red Hat build of Kueue Operator.
-   Install the cert-manager Operator.
-   See *Configuring workload management with Kueue* and *Installing the distributed workloads components*.

Trainer \(`trainer`\)
:   -   Install the JobSet Operator. For more information, see *Installing the JobSet Operator*.

Model serving platform \(`kserve`\)
:   -   Install the cert-manager Operator.
-   To configure custom CPU and memory resource allocations for the OAuth proxy sidecar container in KServe inference service pods, see *Configure OAuth proxy sidecar resources for KServe*.

Distributed Inference with llm-d \(advanced `kserve`\)
:   -   Install the cert-manager Operator.
-   Install the Red Hat Connectivity Link Operator.
-   Install the Red Hat Leader Worker Set Operator.
-   To use the built-in observability dashboards for Distributed Inference with llm-d deployments, install the Cluster Observability Operator. For more information, see *Installing the Cluster Observability Operator*.
-   See *Deploying models by using Distributed Inference with llm-d*.

OGX and RAG workloads \(`ogxoperator`\)
:   -   Install the OGX Operator.
-   Install the Red Hat OpenShift Service Mesh Operator 3.x.
-   Install the cert-manager Operator.
-   Ensure you have GPU-enabled nodes available on your cluster.
-   Install the Node Feature Discovery Operator.
-   Install the NVIDIA GPU Operator.
-   Configure access to S3-compatible object storage for your model artifacts.
-   See *Working with OGX*.

Model registry \(`modelregistry`\)
:   -   Configure access to an external MySQL database 5.x or later; 8.x is recommended.
-   Configure access to S3-compatible object storage.
-   See *Creating a model registry*.

## Additional resources

-   [Configuring pipelines with your own Argo Workflows instance](configuring-pipelines-with-your-own-argo-workflows-instance.md)
-   [Configuring workload management with Kueue](../administer/configuring-workload-management-with-kueue.md)
-   [Installing the distributed workloads components in a connected environment](installing-the-distributed-workloads-components.md)
-   [Installing the distributed workloads components in a disconnected environment](installing-the-distributed-workloads-components.md)
-   [Installing the JobSet Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.21/html/ai_workloads/jobset-operator)
-   [Configure OAuth proxy sidecar resources for KServe in a connected environment](configuring-oauth-proxy-sidecar-resources.md)
-   [Configure OAuth proxy sidecar resources for KServe in a disconnected environment](configuring-oauth-proxy-sidecar-resources.md)
-   [Installing the Cluster Observability Operator](https://docs.redhat.com/en/documentation/red_hat_openshift_cluster_observability_operator/1-latest/html/installing_red_hat_openshift_cluster_observability_operator/installing-cluster-observability-operators)
-   [Deploying models by using Distributed Inference with llm-d](../deploy/deploying-models-using-distributed-inference.md)
-   [Working with OGX](../develop/activate-and-deploy-ogx-server.md)
-   [Creating a model registry](../develop/creating-a-model-registry.dita)
