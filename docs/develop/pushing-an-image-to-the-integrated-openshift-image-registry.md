---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Make your custom training image available to others {#pushing-an-image-to-the-integrated-openshift-image-registry}

To make an image available to other users in your OpenShift cluster, you can push the image to the *integrated OpenShift image registry*, a built-in container image registry.

## Prerequisites

-   Your cluster administrator has exposed the integrated image registry, as described in [Exposing the registry](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/registry/securing-exposing-registry).
-   You have Podman installed in your local environment.

    For more information about Podman and container registries, see [Building, running, and managing containers](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/building_running_and_managing_containers/index).


## About this task

For more information about the integrated OpenShift image registry, see [Integrated OpenShift image registry](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/registry/registry-overview-1#registry-integrated-openshift-registry_registry-overview).

## Procedure

1.  In a terminal window, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Set the `IMG` environment variable to the name of your image. In the example commands in this section, `my_training_image` is the name of the image.

    ```
    export IMG=my_training_image
    ```

3.  Log in to the integrated image registry:

    ```
    podman login -u $(oc whoami) -p $(oc whoami -t) $(oc registry info)
    ```

4.  Tag the image for the integrated image registry:

    ```
    podman tag ${IMG} $(oc registry info)/$(oc project -q)/${IMG}
    ```

5.  Push the image to the integrated image registry:

    ```
    podman push $(oc registry info)/$(oc project -q)/${IMG}
    ```

6.  Retrieve the image repository location for the tag that you want:

    ```
    oc get is ${IMG} -o jsonpath=\'{.status.tags[?(@.tag=="<TAG>")].items[0].dockerImageReference}'
    ```

    Any user can now use your image by specifying this retrieved image location value in the `image` parameter of a Ray cluster or training job.
