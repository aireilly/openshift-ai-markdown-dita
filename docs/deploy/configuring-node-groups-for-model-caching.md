---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure node groups for model caching {#configuring-node-groups-for-model-caching}

When you enable model caching, the Red Hat OpenShift AI Operator automatically creates a `LocalModelNodeGroup` for all nodes specified in the `DataScienceCluster` CR. You do not need to create a `LocalModelNodeGroup` manually unless you want to cache models on only a subset of those nodes.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have enabled model caching in the `DataScienceCluster` CR.
-   Your target nodes have local NVMe storage or `hostPath` volumes available.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

For example, if the `DataScienceCluster` CR specifies `node1`, `node2`, and `node3`, the Operator creates a `LocalModelNodeGroup` that includes all three nodes. If you want to cache a model on only `node1` and `node2`, you can create an additional `LocalModelNodeGroup` that includes only those nodes.

A node group specifies the `PersistentVolume` and `PersistentVolumeClaim` templates used to provision storage on each node in the group.

## Procedure

1.  Optional: To cache models on a subset of nodes, create a YAML file named `node-group.yaml` with the following content:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LocalModelNodeGroup
    metadata:
      name: <node_group_name>
    spec:
      storageLimit: <storage_limit>
      persistentVolumeSpec:
        accessModes:
          - ReadWriteOnce
        capacity:
          storage: <storage_capacity>
        local:
          path: /var/lib/kserve/models
        nodeAffinity:
          required:
            nodeSelectorTerms:
              - matchExpressions:
                  - key: kserve/localmodel
                    operator: In
                    values:
                      - worker
        persistentVolumeReclaimPolicy: Retain
        storageClassName: ""
        volumeMode: Filesystem
      persistentVolumeClaimSpec:
        accessModes:
          - ReadWriteOnce
        resources:
          requests:
            storage: <storage_capacity>
        storageClassName: ""
        volumeMode: Filesystem
    ```

    In the preceding YAML, set the following values.

    `<node_group_name>`
    :   Specifies a descriptive name for the node group, for example, `gpu-nodes`.

    `<storage_limit>`
    :   Specifies the maximum total storage for cached models on each node in this group, for example, `500Gi`. Set this value to accommodate the total size of all models you plan to cache on each node.

    `<storage_capacity>`
    :   Specifies the storage capacity for the PersistentVolume and PersistentVolumeClaim on each node, for example, `500Gi`. This value must be equal to or greater than the `storageLimit`.

    !!! important
        The `local.path` in the PersistentVolume specification must be `/var/lib/kserve/models`. This path must match the hostPath used by the `localmodelnode-agent` DaemonSet.

2.  Create the `LocalModelNodeGroup` resource:

    ```terminal
    $ oc apply -f node-group.yaml
    ```


## Verification

1.  Verify that `PersistentVolumes` are created and bound:

    ```terminal
    $ oc get pv -l kserve/localmodel
    ```

    The `PersistentVolumes` show a status of `Bound`.

2.  Verify that the `localmodelnode-agent` DaemonSet pods are running on the target nodes:

    ```terminal
    $ oc get pods -n redhat-ods-applications -l app=localmodelnode-agent
    ```

    Each target node has a running agent pod.

3.  Verify the node group status:

    ```terminal
    $ oc get localmodelnodegroup <node_group_name> -oyaml
    ```

    The `status.available` and `status.used` fields show the storage capacity.

    !!! note
        The `status.available` and `status.used` fields might not be populated until models begin caching on the node group. A newly created node group without cached models might show empty status fields.
