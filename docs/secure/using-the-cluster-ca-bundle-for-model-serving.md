---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure model serving endpoints to trust the cluster-wide certificate {#using-the-cluster-ca-bundle-for-model-serving}

By default, the model serving platform in OpenShift AI uses a self-signed certificate generated at installation for the endpoints that are created when deploying a server.

## Prerequisites

-   You have cluster administrator access for the OpenShift cluster where Red Hat OpenShift AI is installed.
-   You have configured cluster-wide certificates in OpenShift.

## About this task

If you have configured cluster-wide certificates on your OpenShift cluster, they are used by default for other types of endpoints, such as endpoints for routes.

The following procedure explains how to use the same certificate that you already have for your OpenShift cluster.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  From the list of projects, open the `openshift-ingress` project.

4.  Click **YAML**.

5.  Search for "cert" to find a secret with a name that includes "cert". For example, `rhods-internal-primary-cert-bundle-secret`. The contents of the secret should contain two items that are used for all OpenShift Routes: `tls.cert` \(the certificate\) and `tls.key` \(the key\).

6.  Copy the reference to the secret.

7.  From the list of projects, open the `istio-system` project.

8.  Create a YAML file and paste the reference to the secret that you copied from the `openshift-ingress` YAML file.

9.  Edit the YAML code to keep only the relevant content, as shown in the following example. Replace `rhods-internal-primary-cert-bundle-secret` with the name of your secret:

    ```yaml
    kind: Secret
    apiVersion: v1
    metadata:
    name: rhods-internal-primary-cert-bundle-secret
    data:
    tls.crt: >-
        LS0tLS1CRUd...
    tls.key: >-
        LS0tLS1CRUd...
    type: kubernetes.io/tls
    ```

10. Save the YAML file in the `istio-system` project.

11. Log in to the OpenShift web console as a cluster administrator.

12. From the OpenShift web console, go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
13. Click **Data Science Cluster**, and then click **default-dsc** → **YAML**.

14. Edit the `kserve` configuration section to refer to your secret as shown in the following example. Replace `rhods-internal-primary-cert-bundle-secret` with the name of the secret that you created in Step 8.

    ```yaml
    kserve:
    devFlags: {}
    managementState: Managed
    serving:
        ingressGateway:
        certificate:
            secretName: rhods-internal-primary-cert-bundle-secret
            type: Provided
        managementState: Managed
        name: knative-serving
    ```
