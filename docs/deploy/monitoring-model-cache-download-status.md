---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Monitor model cache download status {#monitoring-model-cache-download-status}

You can monitor the download progress of cached models to discover when a model is ready for use by an `InferenceService`. Model Cache provides status information for node-local caches and shared persistent storage caches.

## Prerequisites

-   You have created a `LocalModelCache` or `LocalModelNamespaceCache` resource.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Check the cache status:

    ```terminal
    $ oc get localmodelcache <cache_name> -oyaml
    $ oc get localmodelnamespacecache <cache_name> -n <namespace> -oyaml
    ```

    In the output, review the following status fields. For shared storage, review the `Ready` condition to confirm that the PVC was validated and the import Job completed.

    -   For node-local caches, `status.copies.available` is the number of nodes that have the model downloaded and ready.
    -   For node-local caches, `status.copies.total` is the total number of nodes where the model is expected to be downloaded.
    -   For node-local caches, `status.copies.failed` is the number of nodes where the download failed.
    -   `status.nodeStatus` — For node-local caches, a map of node names to their current download status.

        The `nodeStatus` field uses the following values:

        <table>
        <thead>
        <tr><th>Status</th><th>Description</th></tr>
        </thead>
        <tbody>
        <tr><td><p><code>NodeNotReady</code></p></td><td><p>The node is not ready for model downloads.</p></td></tr>
        <tr><td><p><code>NodeDownloadPending</code></p></td><td><p>The download job is created but has not started.</p></td></tr>
        <tr><td><p><code>NodeDownloading</code></p></td><td><p>The model is being downloaded to the node.</p></td></tr>
        <tr><td><p><code>NodeDownloaded</code></p></td><td><p>The model is downloaded and ready for use.</p></td></tr>
        <tr><td><p><code>NodeDownloadError</code></p></td><td><p>The download failed on this node.</p></td></tr>
        </tbody>
        </table>

2.  For a node-local cache, check per-node download status for more detail:

    ```terminal
    $ oc get localmodelnode <node_name> -oyaml
    ```

    The `status.modelStatus` field shows the status of each model on the node. The `modelStatus` field uses the following values:

    <table>
    <thead>
    <tr><th>Status</th><th>Description</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>ModelDownloadPending</code></p></td><td><p>The download is queued but has not started.</p></td></tr>
    <tr><td><p><code>ModelDownloading</code></p></td><td><p>The model is currently being downloaded.</p></td></tr>
    <tr><td><p><code>ModelDownloaded</code></p></td><td><p>The model is available on this node.</p></td></tr>
    <tr><td><p><code>ModelDownloadError</code></p></td><td><p>The download failed for this model on this node.</p></td></tr>
    </tbody>
    </table>

3.  Check the download jobs for troubleshooting:

    ```terminal
    $ oc get jobs -n kserve-localmodel-jobs
    ```

    For node-local caching, each download job corresponds to a model being downloaded to a specific node. For shared storage, the cache uses one import Job. A failed Job indicates an import problem.

4.  View the logs of a download job:

    ```terminal
    $ oc logs job/<job_name> -n kserve-localmodel-jobs
    ```


## Verification

-   For a node-local cache, a model is ready for use by an `InferenceService` when `status.copies.available` equals `status.copies.total`, all entries in `status.nodeStatus` show `NodeDownloaded`, and `status.copies.failed` is `0`.
-   For a shared-storage cache, a model is ready for use when the cache `Ready` condition is `True` after the PVC validation and import Job complete.
