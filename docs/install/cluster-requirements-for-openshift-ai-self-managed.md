---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Cluster requirements for OpenShift AI {#cluster-requirements-for-openshift-ai-self-managed}

Your OpenShift cluster must meet the following requirements before you install Red Hat OpenShift AI.

Subscriptions
:   -   A subscription for Red Hat OpenShift AI is required.

    Contact your Red Hat account manager to purchase new subscriptions.


Cluster administrator access
:   -   Cluster administrator access is required to install OpenShift AI.
-   You can use an existing cluster or create a new one that meets the supported version requirements for your environment.

OpenShift Kubernetes Engine support
:   !!! note
    While OpenShift Kubernetes Engine \(OKE\) typically restricts the installation of certain post-installation Operators, Red Hat provides a specific licensing exception for Red Hat OpenShift AI users. This exception exclusively applies to Operators used to support Red Hat OpenShift AI workloads. Installing or using these Operators for purposes unrelated to OpenShift AI is a violation of the OKE service agreement.

The following Operators are required dependencies for Red Hat OpenShift AI 2.x and 3.x. These Operators are *not supported* on OKE, but can be installed if given an exception.

<table>
<thead>
<tr><th>Red Hat OpenShift AI version</th><th>Operator (Unsupported, Exception Required)</th></tr>
</thead>
<tbody>
<tr><td><p>2.x</p></td><td><p>Authorino Operator, Service Mesh Operator, Serverless Operator</p></td></tr>
<tr><td><p>3.x</p></td><td><p>Job-set-operator, openshift-custom-metrics-autoscaler-operator, cert-manager Operator, Leader Worker Set Operator, Red Hat Connectivity Link Operator, Kueue Operator (RHBOK), SR-IOV Operator, GPU Operator (with custom configurations), OpenTelemetry, Tempo, Cluster Observability Operator, IBM Spyre Operator.</p></td></tr>
</tbody>
</table>

Operator Lifecycle Manager configuration
:   !!! note
    On OpenShift 4.21 and later, the OLMv1 catalog is enabled by default as a Technology Preview feature. If you plan to install dependency Operators, such as the Node Feature Discovery \(NFD\) Operator or the NVIDIA GPU Operator from OperatorHub, you might be redirected to a `ClusterExtensions` page instead of the standard installation form. To restore the standard installation experience, disable the OLMv1 catalog before installing these Operators. For more information, see *Troubleshooting reference: Installation*.

Cluster configuration
:   -   A minimum of 2 worker nodes with at least 8 CPUs and 32 GiB RAM each is required to install the Operator.
-   For single-node OpenShift clusters, the node must have at least 32 CPUs and 128 GiB RAM.
-   Additional resources are required depending on your workloads.
-   Open Data Hub must not be installed on the cluster.

Storage requirements
:   -   Your cluster must have a default storage class that supports dynamic provisioning. To confirm that a default storage class is configured, run the following command:

    ```terminal
    $ oc get storageclass
    ```


If no storage class is marked as the default, see *Changing the default storage class* in the OpenShift Container Platform documentation.

Identity provider configuration
:   -   An identity provider must be configured for your OpenShift cluster, which provides authentication for OpenShift AI. See *Understanding identity provider configuration*.
-   You must access the cluster as a user with the `cluster-admin` role; the `kubeadmin` user is not allowed. For more information, see the relevant documentation:
    -   OpenShift Container Platform: *Creating a cluster admin*
    -   OpenShift Dedicated: *Managing OpenShift Dedicated administrators*
    -   ROSA: *Creating a cluster administrator user for quick cluster access*

Object storage
:   -   Several components of OpenShift AI require or can use S3-compatible object storage, such as AWS S3, MinIO, Ceph, or IBM Cloud Storage. Object storage provides HTTP-based access to data by using the S3 API, which is the standard interface for most object storage services.
-   Object storage is required for:
    -   Single-model serving platform, for storing and deploying models.
    -   AI pipelines, for storing artifacts, logs, and intermediate results.
-   Object storage can also be used by:
    -   Workbenches, for accessing large datasets.
    -   Kueue-based workloads, for reading input data and writing output results.
    -   Code executed inside pipelines, for persisting generated models or other artifacts.

Custom namespaces
:   -   By default, OpenShift AI uses predefined namespaces, but you can define custom namespaces for the Operator, applications, and workbenches if needed. Namespaces created by OpenShift AI typically include `openshift` or `redhat` in their name. Do not rename these system namespaces because they are required for OpenShift AI to function properly.
-   If you use custom namespaces, create and label them before installing the OpenShift AI Operator. See *Configure custom namespaces*.

!!! important
    In OpenStack, CodeReady Containers \(CRC\), and other private cloud environments without integrated external DNS, you must manually configure DNS A or CNAME records after installing the Operator and components, when the LoadBalancer IP becomes available. For more information, see *Configuring External DNS for RHOAI 3.x on OpenStack and Private Clouds*.

## Additional resources

-   [redhat.com/en/contact](https://www.redhat.com/en/contact/)
-   [About OpenShift Kubernetes Engine](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/overview/oke-about#feature-summary)
-   [Troubleshooting common installation problems in a connected environment](troubleshooting-common-installation-problems.md)
-   [Troubleshooting common installation problems in a disconnected environment](troubleshooting-common-installation-problems.md)
-   [Configuring External DNS for RHOAI 3.x on OpenStack and Private Clouds](https://access.redhat.com/articles/7133770)
-   [Changing the default storage class](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/storage/dynamic-provisioning#change-default-storage-class_dynamic-provisioning)
-   [Understanding identity provider configuration](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/understanding-identity-provider)
-   [Creating a cluster admin](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/using-rbac#creating-cluster-admin_using-rbac)
-   [Managing OpenShift Dedicated administrators](https://docs.redhat.com/en/documentation/openshift_dedicated/4/html/authentication_and_authorization/osd-admin-roles#dedicated-administrators-adding-user_osd-admin-roles)
-   [Creating a cluster administrator user for quick cluster access](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws_classic_architecture/4/html/getting_started/rosa-quickstart-guide-ui)
-   [Configuring custom namespaces in a connected environment](configuring-custom-namespaces.md)
-   [Configuring custom namespaces in a disconnected environment](configuring-custom-namespaces.md)
