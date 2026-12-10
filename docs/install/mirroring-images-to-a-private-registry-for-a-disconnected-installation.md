---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Mirror images to a private registry for a disconnected installation {#mirroring-images-to-a-private-registry-for-a-disconnected-installation}

You can install the Red Hat OpenShift AI Operator to your OpenShift cluster in a disconnected environment by mirroring the required container images to a private container registry.

## Prerequisites

-   You have cluster administrator access to a running OpenShift Container Platform cluster, version 4.19 or greater.
-   You have credentials for Red Hat OpenShift Cluster Manager \([https://console.redhat.com/openshift/](https://console.redhat.com/openshift/)\).
-   Your mirroring machine is running Linux, has 100 GB of space available, and has access to the Internet so that it can obtain the images to populate the mirror repository.
-   You have installed the OpenShift CLI \(`oc`\).
-   You have reviewed the component requirements and identified all operators you must mirror in addition to the Red Hat OpenShift AI Operator. See [Requirements for OpenShift AI](requirements-for-openshift-ai-self-managed.md).

!!! note
    This procedure uses the oc-mirror plugin v2; the oc-mirror plugin v1 is now deprecated. For more information, see [Changes from oc-mirror plugin v1 to v2](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/oc-mirror-migration-v1-to-v2#oc-mirror-migration-differences_oc-mirror-migration-v1-to-v2) in the OpenShift documentation.

## About this task

After mirroring the images to a container registry, you can install Red Hat OpenShift AI Operator by using OperatorHub.

You can use the *mirror registry for Red Hat OpenShift*, a small-scale container registry, as a target for mirroring the required container images for OpenShift AI in a disconnected environment. Using the mirror registry for Red Hat OpenShift is optional if another container registry is already available in your installation environment.

A standard disconnected installation requires only the images for the Red Hat OpenShift AI Operator and any other operators that your deployment uses. The Disconnected Image Helper \(DIH\) is optional. Use the DIH only if your deployment requires additional images, or images that are otherwise unsupported by the standard disconnected installation process.

## Procedure

1.  Create a mirror registry. See [Creating a mirror registry with mirror registry for Red Hat OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/installing-mirroring-creating-registry) in the OpenShift Container Platform documentation.

2.  To mirror registry images, install the `oc-mirror` OpenShift CLI plugin v2 on your mirroring machine running Linux. See [Installing the oc-mirror OpenShift CLI plugin](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/about-installing-oc-mirror-v2#installation-oc-mirror-installing-plugin_about-installing-oc-mirror-v2) in the OpenShift Container Platform documentation.

    !!! important
        The oc-mirror plugin v1 is deprecated. Red Hat recommends that you use the oc-mirror plugin v2 for continued support and improvements.

3.  Create a container image registry credentials file that allows mirroring images from Red Hat to your mirror. See [Configuring credentials that allow images to be mirrored](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/about-installing-oc-mirror-v2#installation-adding-registry-pull-secret_about-installing-oc-mirror-v2) in the OpenShift Container Platform documentation.

4.  Create a file called `imageset-config.yaml` and populate it with values suitable for the image set configuration in your deployment.

    -   To view a list of the available OpenShift versions, run the following command. This might take several minutes. If the command returns errors, repeat the steps in [Configuring credentials that allow images to be mirrored](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/about-installing-oc-mirror-v2#installation-adding-registry-pull-secret_about-installing-oc-mirror-v2).

        ```
        oc-mirror list operators
        ```

    -   To see the available channels for a package in a specific version of OpenShift Container Platform \(for example, 4.19\), run the following command:

        ```
        oc-mirror list operators --catalog=registry.redhat.io/redhat/redhat-operator-index:v4.19 --package=<package_name>
        ```

    -   For information about subscription update channels, see [Understanding update channels](understanding-update-channels.md).

        !!! important
            The example image set configurations are for demonstration purposes only and might need further alterations depending on your deployment.

            To identify the attributes most suitable for your deployment, see [Image set configuration parameters](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/disconnected_environments/installing-mirroring-disconnected#oc-mirror-imageset-config-params_installing-mirroring-disconnected) and [Image set configuration examples](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/disconnected_environments/installing-mirroring-disconnected#oc-mirror-image-set-examples_installing-mirroring-disconnected) in the OpenShift Container Platform documentation.

        **Example imageset-config.yaml**

        ```yaml
        kind: ImageSetConfiguration
        apiVersion: mirror.openshift.io/v1alpha2
        mirror:
          operators:
            - catalog: registry.redhat.io/redhat/redhat-operator-index:v4.19
              packages:
                - name: rhods-operator
                  channels:
                    - name: stable
                      minVersion: 2.25.0
                      maxVersion: 2.25.0
                - name: <additional_operator_name>
                  channels:
                    - name: stable
          additionalImages:
            - name: <additional_image_name>
        ```


    If you plan to deploy the OpenShell Technology Preview on a restricted network, compare the required OpenShell image digests with the images in your image set. Add any missing digests under `mirror.additionalImages` before you run `oc mirror`. See [Prepare OpenShell artifacts for a restricted network](prepare-openshell-artifacts-for-a-restricted-network.md) for the image inventory.

5.  Optional: If your deployment requires additional images, or images that are otherwise unsupported by the standard disconnected installation process, use the Disconnected Image Helper \(DIH\) to identify them. Open the example image set configuration file \(`rhoai-<version>.md`\) from the [Disconnected Image Helper \(DIH\)](https://github.com/red-hat-data-services/rhoai-disconnected-install-helper/tree/main) repository, examine its contents, and add any images that you need to your `imageset-config.yaml` file.

    The DIH is optional and is not required for a standard disconnected installation. The DIH file includes a list of **Additional images** and a list of older **Unsupported images** that are not included in the standard disconnected installation process. The older unsupported images are no longer maintained by Red Hat but are included for convenience, such as when importing older resources or maintaining compatibility with previous environments. Add only the images that your deployment requires.

6.  Download the specified image set configuration to a local file on your mirroring machine:

    -   Replace `<mirror_rhoai>` with the target directory where you want to output the image set file.
    -   The target directory path must start with `file://`.
    -   The download might take several minutes.

        ```
        $ oc mirror -c imageset-config.yaml file://<mirror_rhoai> --v2
        ```

        !!! tip
            If the `tls: failed to verify certificate: x509: certificate signed by unknown authority` error is returned and you want to ignore it, set `skipTLS` to `true` in your image set configuration file and run the command again.

7.  Verify that the image set `.tar` files were created:

    ```
    $ ls <mirror_rhoai>
    ```

    The following is an example of the output:

    ```
    mirror_000001.tar, mirror_000002.tar
    ```

    If an `archiveSize` value was specified in the image set configuration file, the image set might be separated into multiple `.tar` files.

8.  Optional: Verify that total size of the image set `.tar` files is around 75 GB:

    ```
    $ du -h --max-depth=1 ./<mirror_rhoai>/
    ```

    If the total size of the image set is significantly less than 75 GB, run the `oc mirror` command again.

9.  Upload the contents of the generated image set to your target mirror registry:

    -   Replace `<mirror_rhoai>` with the directory that contains your image set `.tar` files.
    -   Replace `<registry.example.com:5000>` with your mirror registry.

        ```
        $ oc mirror -c imageset-config.yaml --from file://<mirror_rhoai> docker://<registry.example.com:5000> --v2
        ```

        !!! tip
            If the `tls: failed to verify certificate: x509: certificate signed by unknown authority` error is returned and you want to ignore it, run the following command:

            ```
            $ oc mirror --dest-tls-verify false --from=./<mirror_rhoai> docker://<registry.example.com:5000> --v2
            ```

10. Log in to your target OpenShift cluster using the OpenShift CLI as a user with the `cluster-admin` role.

11. Verify that the YAML files are present for the `ImageDigestMirrorSet` and `CatalogSource` resources:

    -   Replace `<mirror_rhoai>` with the directory that contains your image set `.tar` files.

        ```
        $ ls <mirror_rhoai>/working-dir/cluster-resources/
        ```

        The following is an example of the output:

        ```
        cs-redhat-operator-index.yaml
        idms-oc-mirror.yaml
        ```

12. Install the generated resources into the cluster:

    -   Replace `<oc_mirror_workspace_path>` with the path to your oc mirror workspace.

        ```
        $ oc apply -f <oc_mirror_workspace_path>/working-dir/cluster-resources
        ```


## Verification

-   Verify that the `CatalogSource` and pod were created successfully:

    ```
    $ oc get catalogsource,pod -n openshift-marketplace
    ```

    This should return at least one catalog and two pods.

-   Check that the Red Hat OpenShift AI Operator exists in the OperatorHub:
    1.  Log in to the OpenShift web console.
    2.  Click **Operators** → **OperatorHub**.

        The **OperatorHub** page opens.

    3.  Confirm that the Red Hat OpenShift AI Operator is shown.
-   If you mirrored additional operators, check that those operators exist in the OperatorHub.
-   If you plan to deploy OpenShell on a restricted network, verify that the applied `ImageDigestMirrorSet` maps the source repositories in the required OpenShell image references to the intended mirror. See [Install OpenShell on a restricted network](install-openshell-on-a-restricted-network.md) for the mirror configuration and image-pull checks.

## Additional resources

-   [Mirroring images for a disconnected installation by using the oc-mirror plugin v2](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/disconnected_environments/about-installing-oc-mirror-v2)
