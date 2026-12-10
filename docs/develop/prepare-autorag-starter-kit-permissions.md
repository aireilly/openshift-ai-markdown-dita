---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Request permissions to deploy an AutoRAG starter kit {#prepare-autorag-starter-kit-permissions}

Ask a cluster administrator to grant the scoped access that the starter kit’s deployment targets require.

## Prerequisites

-   You have downloaded and extracted an AutoRAG starter kit as described in [Download an AutoRAG starter kit](download-autorag-starter-kit.md).
-   The OpenShell gateway is installed.
-   A cluster administrator can grant the required namespace and cluster access.
-   You know the application namespace, the OpenShell namespace, and the OpenShift AI operator namespace. By default, `OPENSHELL_NAMESPACE` is `openshell` and `RHOAI_CSV_NAMESPACE` is `redhat-ods-operator`.

The following access is required:

<table>
<thead>
<tr><th>Access scope</th><th>Required access</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p>Application namespace</p></td><td><p>Create and update <code>BuildConfig</code>, <code>ImageStream</code>, and <code>Build</code> resources; read the MaaS and vector-database Secrets and the cluster CA ConfigMap; create ServiceAccounts, ServiceAccount tokens, and Secrets; create the RoleBinding that lets the OpenShell sandbox pull the image</p></td><td><p>Builds the agent image, loads credentials, creates the agent identity and token, reads CA material, and grants image-pull access</p></td></tr>
<tr><td><p>OpenShell namespace</p></td><td><p>Read the <code>openshell-client-tls</code> Secret; create a token for the <code>openshell-sandbox</code> ServiceAccount; create, update, and delete Routes; read Sandbox resources</p></td><td><p>Fetches the mTLS client certificate, creates the reviewer token, exposes the agent Route, and checks sandbox state</p></td></tr>
<tr><td><p>OpenShift AI operator namespace</p></td><td><p>Read <code>ClusterServiceVersion</code> resources</p></td><td><p>Resolves the OpenShell CLI image and sandbox base image</p></td></tr>
<tr><td><p>Cluster scope</p></td><td><p>Read the <code>ingresses.config.openshift.io</code> resource named <code>cluster</code></p></td><td><p>Supplies the applications domain for the agent Route</p></td></tr>
</tbody>
</table>

## About this task

RAG application deployment is Technology Preview.

## Procedure

1.  If you have the required access, perform the remaining steps yourself. Otherwise, ask a cluster administrator to perform them for you.

2.  Ask the deploying user to run the following command and record the application namespace:

    ```terminal
    $ oc project -q
    ```

3.  In the application namespace, grant the deploying user the OpenShift `admin` role.

4.  In the OpenShift AI operator namespace, grant the deploying user read access to `ClusterServiceVersion` resources.

    If this access cannot be granted, tell the deploying user to set both `OPENSHELL_BASE_IMAGE` and `OPENSHELL_CLI_IMAGE`. These overrides avoid reading image references from the OpenShift AI `ClusterServiceVersion`.

5.  In the OpenShell namespace, grant the deploying user read access to the `openshell-client-tls` Secret, permission to create a token for the `openshell-sandbox` ServiceAccount, permission to manage Routes, and read access to Sandbox resources. The `view` role is not sufficient.

6.  At cluster scope, grant the deploying user read access to the `ingresses.config.openshift.io` resource named `cluster`.

7.  Ask the deploying user to repeat the starter-kit deployment targets and to confirm that certificate refresh, image build, and sandbox deployment complete.


## Verification

-   The deploying user can run the starter-kit deployment targets without authorization errors.
-   Certificate refresh, image build, and sandbox deployment complete.

## Additional resources

-   [Download an AutoRAG starter kit](download-autorag-starter-kit.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
