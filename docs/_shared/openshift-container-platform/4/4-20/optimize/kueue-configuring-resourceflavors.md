---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configuring a resource flavor {#configuring-resourceflavors}

After you have configured a `ClusterQueue` object, you can configure a `ResourceFlavor` object.

## Prerequisites

-   The Red Hat build of Kueue Operator is installed on your cluster.
-   You have cluster administrator permissions or the `kueue-batch-admin-role` role.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

Resources in a cluster are typically not homogeneous. If the resources in your cluster are homogeneous, you can use an empty `ResourceFlavor` instead of adding labels to custom resource flavors.

You can use a custom `ResourceFlavor` object to represent different resource variations that are associated with cluster nodes through labels, taints, and tolerations. You can then associate workloads with specific node types to enable fine-grained resource management.

## Procedure

1.  Create a `ResourceFlavor` object as a YAML file:

    **Example of an empty `ResourceFlavor` object**

    ```yaml
    apiVersion: kueue.x-k8s.io/v1beta2
    kind: ResourceFlavor
    metadata:
      name: default-flavor
    ```

    **Example of a custom `ResourceFlavor` object**

    ```yaml
    apiVersion: kueue.x-k8s.io/v1beta2
    kind: ResourceFlavor
    metadata:
      name: "x86"
    spec:
      nodeLabels:
        cpu-arch: x86
    ```

2.  Apply the `ResourceFlavor` object by running the following command:

    ```terminal
    $ oc apply -f <filename>.yaml
    ```
