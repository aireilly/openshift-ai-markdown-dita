---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot model caching errors {#troubleshooting-model-caching}

You can diagnose and resolve common issues that occur when configuring and using Model Cache, including caches that use node-local or shared persistent storage. The following sections describe symptoms, causes, and solutions for known issues.

Download job fails with `Init:OOMKilled`
:   The download job’s init container runs out of memory. This typically occurs when the `modelSize` value in the `LocalModelCache` resource is too small for the actual model.

    To resolve the issue, delete the `LocalModelCache` resource and create a new one with a larger `modelSize` value that matches the actual size of the model.

Download jobs appear duplicated
:   Multiple download jobs might be created for the same model and node. This is expected behavior and does not indicate a problem. The `localmodel-controller-manager` creates new download jobs when reconciling cache state. Duplicate jobs do not cause data corruption.

Permission denied errors on download jobs
:   Download jobs or the `localmodelnode-agent` fail with permission denied errors when accessing the local storage path. This typically occurs when the node’s file system permissions do not allow the download job to write to `/var/lib/kserve/models`.

    The Model Cache feature requires the `kserve-localmodel-permissions-scc` SecurityContextConstraints \(SCC\) to be present on the cluster. This SCC grants the necessary Linux capabilities: `CHOWN`, `DAC_OVERRIDE`, and `FOWNER`. You can verify that the SCC exists by running the following command.

    ```terminal
    $ oc get scc kserve-localmodel-permissions-scc
    ```

    If the SCC is missing, verify that model caching is enabled in the `DataScienceCluster` CR and that the Red Hat OpenShift AI Operator has reconciled successfully.

`localmodelnode-agent` DaemonSet not scheduling
:   The `localmodelnode-agent` DaemonSet pods are not scheduled on target nodes. This can occur when nodes do not have the required `kserve/localmodel=worker` label, or when node taints prevent scheduling.

    Verify that target nodes have the correct label:

    ```terminal
    $ oc get nodes -l kserve/localmodel=worker
    ```

    If nodes are missing the label, verify that the `nodeNames` or `nodeSelector` values in the `DataScienceCluster` CR match the target nodes.

`PersistentVolumeClaim` binding failures
:   `PersistentVolumeClaims` for model caching remain in `Pending` state. This can occur when `PersistentVolumes` are not available or when the storage class configuration is incorrect.

    Verify that `PersistentVolumes` exist and are available:

    ```terminal
    $ oc get pv -l kserve/localmodel
    ```

    If `PersistentVolumes` are missing, verify that model caching is enabled in the `DataScienceCluster` CR. If you are using a custom `LocalModelNodeGroup`, verify that the `persistentVolumeSpec` and `persistentVolumeClaimSpec` configurations are correct.

Node-local download stuck in `NodeDownloadPending` state
:   For a node-local cache, the download job is created but never starts downloading. This can indicate credential issues or network connectivity problems.

    Check the download job status:

    ```terminal
    $ oc get jobs -n kserve-localmodel-jobs
    ```

    View the job logs for error messages:

    ```terminal
    $ oc logs job/<job_name> -n kserve-localmodel-jobs
    ```

    Verify that download credentials are configured correctly in the `kserve-localmodel-jobs` namespace:

    ```terminal
    $ oc get secrets -n kserve-localmodel-jobs
    ```

Namespace PSA elevation to `privileged`
:   The `kserve-localmodel-jobs` namespace is configured with a `privileged` Pod Security Admission \(PSA\) level. This is expected behavior. The download jobs and permission-fix init containers require elevated privileges to set file ownership and permissions on the local storage path.

`InferenceService` does not use cached model
:   The `InferenceService` pod downloads the model from remote storage instead of using the local cache. This occurs when the `storageUri` in the `InferenceService` does not match the `sourceModelUri` of the `LocalModelCache` or `LocalModelNamespaceCache` resource.

    Verify that the `storageUri` exactly matches the `sourceModelUri`:

    ```terminal
    $ oc get localmodelcache <cache_name> -o jsonpath='{.spec.sourceModelUri}'
    ```

    Compare the output with the `storageUri` in your `InferenceService`. The values must match, or the `InferenceService``storageUri` must be a subdirectory of the `sourceModelUri`.

    For a node-local cache, also verify that the model download is complete and the node running the `InferenceService` pod has a `NodeDownloaded` status. For a shared-storage cache, verify that the cache reports `Ready` and that the import Job completed.

Shared-storage cache is not ready
:   A `LocalModelNamespaceCache` that uses shared storage is not ready when the referenced persistent volume claim cannot be validated or the model import Job has not completed successfully.

    Verify that the persistent volume claim is in the same namespace as the cache, provides a filesystem that supports `ReadWriteMany`, and has enough capacity for the model weights. Review the cache `Ready` condition and the import Job status.

    A failed import Job remains available for diagnosis. Retry the import only after no consumers are using the destination and the destination data has been cleared. If the import cannot be completed, the serving workload does not fall back to the source storage.
