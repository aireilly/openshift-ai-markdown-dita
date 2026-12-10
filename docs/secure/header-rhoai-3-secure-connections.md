---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Secure OpenShift AI connections and communications with certificates {#header-rhoai-3-secure-connections}

When your cluster uses self-signed certificates or requires custom CA trust, you can configure certificate bundles for OpenShift AI components, so that you can ensure secure TLS communication across all platform services.

When you install Red Hat OpenShift AI, OpenShift automatically applies a default Certificate Authority \(CA\) bundle to manage authentication for most OpenShift AI components, such as workbenches and model servers. These certificates are trusted self-signed certificates that help secure communication. However, as a cluster administrator, you might need to configure additional self-signed certificates to use some components, such as the AI pipeline server and object storage solutions. If an OpenShift AI component uses a self-signed certificate that is not part of the existing cluster-wide CA bundle, you have the following options for including the certificate:

-   Add it to the OpenShift cluster-wide CA bundle.
-   Add it to a custom CA bundle, separate from the cluster-wide CA bundle.

As a cluster administrator, you can also change how to manage authentication for OpenShift AI as follows:

-   Manually manage certificate changes, instead of relying on the OpenShift AI Operator to handle them automatically.
-   Remove the cluster-wide CA bundle, either from all namespaces or specific ones. If you prefer to implement a different authentication approach, you can override the default OpenShift AI behavior, as described in *Removing the CA bundle*.

After installing OpenShift AI, the Red Hat OpenShift AI Operator automatically creates an empty `odh-trusted-ca-bundle` configuration file \(ConfigMap\). The Cluster Network Operator \(CNO\) injects the cluster-wide CA bundle into the `odh-trusted-ca-bundle` configMap with the label `"config.openshift.io/inject-trusted-cabundle"`.

```
apiVersion: v1
kind: ConfigMap
metadata:
  labels:
    app.kubernetes.io/part-of: opendatahub-operator
    config.openshift.io/inject-trusted-cabundle: 'true'
  name: odh-trusted-ca-bundle
```

After the CNO operator injects the bundle, it updates the ConfigMap with the contents of the `ca-bundle.crt` file.

```
apiVersion: v1
kind: ConfigMap
metadata:
  labels:
    app.kubernetes.io/part-of: opendatahub-operator
    config.openshift.io/inject-trusted-cabundle: 'true'
  name: odh-trusted-ca-bundle
data:
  ca-bundle.crt: |
    <BUNDLE OF CLUSTER-WIDE CERTIFICATES>
```

The management of CA bundles is configured through the Data Science Cluster Initialization \(DSCI\) object. Within this object, you can set the `spec.trustedCABundle.managementState` field to one of the following values:

-   `Managed`: \(Default\) The Red Hat OpenShift AI Operator manages the `odh-trusted-ca-bundle` ConfigMap and adds it to all non-reserved existing and new namespaces. It does not add the ConfigMap to any reserved or system namespaces, such as `default`, `openshift-*` or `kube-*`. The Red Hat OpenShift AI Operator automatically updates the ConfigMap to reflect any changes made to the `customCABundle` field.
-   `Unmanaged`: The Red Hat OpenShift AI administrator manually manages the `odh-trusted-ca-bundle` ConfigMap, instead of allowing the Operator to manage it. Changing the `managementState` from `Managed` to `Unmanaged` does not remove the `odh-trusted-ca-bundle` ConfigMap. However, the ConfigMap is no longer automatically updated if changes are made to the `customCABundle` field.

    The `Unmanaged` setting is useful if your organization implements a different method for managing trusted CA bundles, such as Ansible automation, and does not want the Red Hat OpenShift AI Operator to handle certificates automatically. This setting provides greater control, preventing the Operator from overwriting custom configurations.

-   `Removed`: The Red Hat OpenShift AI Operator removes the `odh-trusted-ca-bundle` ConfigMap, if present, and prevents ConfigMaps from being created in new namespaces. Changing this field from `Managed` to `Removed` also deletes the ConfigMap from existing namespaces. This is the default value after upgrading Red Hat OpenShift AI from 2.7 or earlier versions to 3.5.

    The `Removed` setting reduces complexity and mitigates security risks, such as unauthorized certificate changes. In high-security environments, removing the CA bundle ensures that only approved CAs are trusted, reducing the risk of cyberattacks. For example, your organization might want to restrict cluster administrators from creating trusted CA bundles to prevent OpenShift pods from communicating externally.
