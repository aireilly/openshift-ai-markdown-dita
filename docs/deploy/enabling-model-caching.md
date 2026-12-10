---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable model caching {#enabling-model-caching}

You can enable model caching on your cluster so that `InferenceService` pods use locally cached model copies instead of downloading models from remote storage on every startup. Model caching is disabled by default and must be enabled by a cluster administrator through the `DataScienceCluster` custom resource \(CR\).

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed Red Hat OpenShift AI.
-   You have enabled the `KServe` model serving platform on your cluster.
-   Your cluster has nodes with local Non-Volatile Memory Express \(NVMe\) storage or `hostPath` volumes available for model caching.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Log in to the OpenShift CLI \(`oc`\) as a cluster administrator:

    ```terminal
    $ oc login <openshift_cluster_url> -u <username> -p <password>
    ```

2.  Edit the `DataScienceCluster` CR to enable model caching:

    ```terminal
    $ oc edit datasciencecluster <datasciencecluster_name>
    ```

    Replace `<datasciencecluster_name>` with the name of your `DataScienceCluster` resource, for example, `default-dsc`.

3.  In the `spec.components.kserve` section, add the `modelCache` configuration:

    ```yaml
    spec:
      components:
        kserve:
          managementState: Managed
          modelCache:
            managementState: Managed
            cacheSize: <storage_capacity>
            nodeNames:
              - <node_name_1>
              - <node_name_2>
    ```

    In the preceding YAML, set the following values.

    `<storage_capacity>`
    :   Specifies the amount of storage to allocate for model caching on each node, for example, `100Gi`. Ensure the cache size accommodates the models you plan to cache.

    `<node_name_1>`, `<node_name_2>`
    :   Specifies the names of the nodes where models are cached. These nodes must have local storage available.

    Alternatively, you can use a `nodeSelector` label selector instead of `nodeNames` to select target nodes dynamically:

    ```yaml
    spec:
      components:
        kserve:
          managementState: Managed
          modelCache:
            managementState: Managed
            cacheSize: <storage_capacity>
            nodeSelector:
              <label_key>: <label_value>
    ```

    !!! note
        You cannot specify both `nodeNames` and `nodeSelector` in the same configuration. Use `nodeNames` to select specific nodes by name, or use `nodeSelector` to select nodes by label.

4.  Save and close the editor.


## Verification

1.  Verify that the Red Hat OpenShift AI Operator has labeled the target nodes:

    ```terminal
    $ oc get nodes -l kserve/localmodel=worker
    ```

    The target nodes appear in the output with the `kserve/localmodel=worker` label.

2.  Verify that PersistentVolumes are created for the target nodes:

    ```terminal
    $ oc get pv -l kserve/localmodel
    ```

    The output shows `PersistentVolumes` for each target node with a `Bound` status.

3.  Verify that the `localmodelnode-agent` DaemonSet is running on the target nodes:

    ```terminal
    $ oc get daemonset localmodelnode-agent -n redhat-ods-applications
    ```

    The `DESIRED`, `CURRENT`, and `READY` columns show the same value, matching the number of target nodes.


## Next steps

-   [Configure node groups for model caching](configuring-node-groups-for-model-caching.md)
-   [Configure model cache download credentials](configuring-model-cache-credentials.md)
