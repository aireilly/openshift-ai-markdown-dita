---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the distributed workloads components {#installing-the-distributed-workloads-components}

To use the distributed workloads feature in OpenShift AI, you must install several components.

## Prerequisites

-   You have logged in to OpenShift with the `cluster-admin` role and you can access the data science cluster.
-   You have installed Red Hat OpenShift AI.
-   You have installed the Red Hat build of Kueue Operator on your OpenShift cluster, as described in the [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue).
-   You have sufficient resources. In addition to the minimum OpenShift AI resources described in [Install and deploy OpenShift AI](installing-and-deploying-openshift-ai.md) \(for disconnected environments, see [Deploy OpenShift AI in a disconnected environment](deploying-openshift-ai-in-a-disconnected-environment.md)\), you need 1.6 vCPU and 2 GiB memory to deploy the distributed workloads infrastructure.
-   You have installed the cert-manager Operator in OpenShift by using the web console as described in [Install the cert-manager Operator for Red Hat OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/security_and_compliance/cert-manager-operator-for-red-hat-openshift#installing-the-cert-manager-operator-for-red-hat-openshift).
-   If you want to use graphics processing units \(GPUs\), you have enabled GPU support in OpenShift AI. If you use NVIDIA GPUs, see [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md). If you use AMD GPUs, see [AMD GPU integration](../configure/amd-gpu-integration.md).

    !!! note
        In OpenShift AI, Red Hat supports the use of accelerators within the same cluster only.

        Starting from Red Hat OpenShift AI 2.19, Red Hat supports remote direct memory access \(RDMA\) for NVIDIA GPUs only, enabling them to communicate directly with each other by using NVIDIA GPUDirect RDMA across either Ethernet or InfiniBand networks.

-   If you want to use self-signed certificates, you have added them to a central Certificate Authority \(CA\) bundle as described in [Working with certificates](../secure/configure-certificate-trust.md) \(for disconnected environments, see [Working with certificates](../secure/configure-certificate-trust.md)\). No additional configuration is necessary to use those certificates with distributed workloads. The centrally configured self-signed certificates are automatically available in the workload pods at the following mount points:
    -   Cluster-wide CA bundle:

        ```bash
        /etc/pki/tls/certs/odh-trusted-ca-bundle.crt
        /etc/ssl/certs/odh-trusted-ca-bundle.crt
        ```

    -   Custom CA bundle:

        ```bash
        /etc/pki/tls/certs/odh-ca-bundle.crt
        /etc/ssl/certs/odh-ca-bundle.crt
        ```


## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Search for the **Red Hat OpenShift AI** Operator, and then click the Operator name to open the Operator details page.

4.  Click the **Data Science Cluster** tab.

5.  Click the default instance name \(for example, **default-dsc**\) to open the instance details page.

6.  Click the **YAML** tab to show the instance specifications.

7.  Enable the required distributed workloads components. In the `spec.components` section, set the `managementState` field correctly for the required components:

    -   Set `kueue` to `Unmanaged` to allow the Red Hat build of Kueue Operator to manage Kueue.
    -   If you want to use the Ray framework to tune models, set `ray` to `Managed`.
    -   If you want to use the Kubeflow Training Operator to tune models, set `trainingoperator` to `Managed`.
    -   The list of required components depends on whether the distributed workload is run from a pipeline or workbench or both, as shown in the following table.

        **Components required for distributed workloads**

        <table>
        <thead>
        <tr><th>Component</th><th>Pipelines only</th><th>Workbenches only</th><th>Pipelines and workbenches</th></tr>
        </thead>
        <tbody>
        <tr><td><p><code>dashboard</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Managed</code></p></td></tr>
        <tr><td><p><code>aipipelines</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Removed</code></p></td><td><p><code>Managed</code></p></td></tr>
        <tr><td><p><code>kueue</code></p></td><td><p><code>Unmanaged</code></p></td><td><p><code>Unmanaged</code></p></td><td><p><code>Unmanaged</code></p></td></tr>
        <tr><td><p><code>ray</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Managed</code></p></td></tr>
        <tr><td><p><code>trainingoperator</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Managed</code></p></td></tr>
        <tr><td><p><code>workbenches</code></p></td><td><p><code>Removed</code></p></td><td><p><code>Managed</code></p></td><td><p><code>Managed</code></p></td></tr>
        </tbody>
        </table>

8.  Click **Save**. After a short time, the components with a `Managed` state are ready.


## Verification

Check the status of the **kubeflow-training-operator**, **kuberay-operator**, **kueue-controller-manager**, and **openshift-kueue-operator** pods, as follows:

1.  In the OpenShift console, click **Workloads** → **Deployments**.
2.  In the **Search by name** field, enter the following search strings:
    -   In the **redhat-ods-applications** project, search for **kubeflow-training-operator** and **kuberay-operator**.
    -   In the **openshift-kueue-operator** project, search for **kueue-controller-manager** and **openshift-kueue-operator**.
3.  In each case, check the status as follows:
    1.  Click the deployment name to open the deployment details page.
    2.  Click the **Pods** tab.
    3.  Check the pod status.

        When the status of the pods is **Running**, the pods are ready to use.

    4.  To see more information about each pod, click the pod name to open the pod details page, and then click the **Logs** tab.

**Next step:** Configure the distributed workloads feature as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
