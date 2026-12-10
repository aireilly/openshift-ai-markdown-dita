---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy Feature Store in disconnected environments {#deploying-feature-store-in-disconnected-environments}

You can deploy Feature Store in a disconnected OpenShift cluster that has no internet access. You can do this by building a custom container image and configuring the Operator to skip init containers that require external connectivity.

## Prerequisites

-   You have access to an internal OpenShift image registry.
-   You have the Feast base image available for building a custom container image.
-   You have the Feature Store Operator custom resource definitions \(CRDs\) and manifests available locally.
-   You have Kubernetes Secrets configured for the online store, registry database, and offline store.
-   You have Python packages bundled into the image or available from an internal PyPI mirror.
-   You have `imagePullSecrets` attached to the namespace `ServiceAccount`.

## Procedure

1.  Build a custom container image that bundles the feature repository and Python dependencies into the Feast base image. For more information about building a custom container image see the following:

    [Creating images](https://docs.redhat.com/en/documentation/openshift_container_platform/4.21/html/images/creating-images#images-test-s21-basic-testing-workflow_create-images)

2.  Upload the image to your internal OpenShift image registry.

3.  Set `services.disableInitContainers: true` within the `FeatureStore` custom resource \(CR\).

    When `feastProjectDir` is configured in the CR, the Operator starts two init containers:

    `feast-init`
    :   Runs `git clone` or `feast init` to bootstrap the repository.

    `feast-apply`
    :   Runs `feast apply` to register the feature definitions.

        !!! important
            In a disconnected environment, `git clone` cannot reach external repositories. Disable the init containers and create a custom image instead.

4.  Override the image for each enabled service by using the per-service `image` field.

5.  Set `imagePullPolicy: IfNotPresent`.

6.  Configure `imagePullSecrets` on the namespace `ServiceAccount`.

    The following example shows a `FeatureStore` custom resource \(CR\) configured for a disconnected environment:

    ```yaml
    apiVersion: feast.dev/v1
    kind: FeatureStore
    metadata:
      name: airgap-production
      labels:
        feature-store-ui: enabled
    spec:
      feastProject: my_project
      services:
        disableInitContainers: true
        onlineStore:
          persistence:
            store:
              type: redis
              secretRef:
                name: feature-store-online-store
          server:
            image: registry.internal.example.com/feast/feature-server:v0.61
            imagePullPolicy: IfNotPresent
            resources:
              requests:
                cpu: "1"
                memory: 1Gi
              limits:
                cpu: "2"
                memory: 2Gi
        registry:
          local:
            persistence:
              store:
                type: sql
                secretRef:
                  name: feature-store-registry
            server:
              image: registry.internal.example.com/feast/feature-server:v0.61
              imagePullPolicy: IfNotPresent
    ```

    !!! note
        If you disable init containers, populate the registry by running `feast apply` from a CI/CD pipeline that has access to the registry database. Alternatively, use the Operator’s CronJob through `spec.cronJob` for disconnected environments.


## Verification

-   Verify that all pods start without `ImagePullBackOff` errors:

    ```terminal
    $ oc get pods -n <namespace>
    ```


If you pulled the images successfully from the internal registry, all pods will have a `Running` status with no restarts:

\+

<table>
<thead>
<tr><th>Name</th><th>Ready</th><th>Status</th><th>Restarts</th><th>Age</th></tr>
</thead>
<tbody>
<tr><td><p>airgap-production-online-store-xxx-yyy</p></td><td><p>1/1</p></td><td><p>Running</p></td><td><p>0</p></td><td><p>2m</p></td></tr>
<tr><td><p>airgap-production-registry-xxx-yyy</p></td><td><p>1/1</p></td><td><p>Running</p></td><td><p>0</p></td><td><p>2m</p></td></tr>
</tbody>
</table>

\+ If a pod shows `ImagePullBackOff` or `ErrImagePull` in the `STATUS` column, the image was not found in the internal registry. You must verify that the image was mirrored correctly and that `imagePullSecrets` is configured on the namespace `ServiceAccount`.
