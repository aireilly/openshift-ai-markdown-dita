---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a custom image by using the `ImageStream` CRD {#api-custom-image-creating}

You can create a custom image by using the `ImageStream` Custom Resource Definition \(CRD\) to provide data scientists with a workbench image tailored to your project requirements.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

You configure an `ImageStream` CRD and use it to create the `ImageStream` Custom Resource \(CR\) that defines the custom image. The `ImageStream` CR provides a URL for the custom image, which you need when you want to use the custom image to configure a workbench.

The custom image that you create also becomes available in the OpenShift AI dashboard so that your data scientist users can select it when they create a workbench.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in as shown in the following example:

    ```terminal
    oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Define the `ImageStream` CRD.

    1.  Create a YAML manifest file named `notebook-image-stream.yaml`.

    2.  Copy the following configuration and paste it in the `notebook-image-stream.yaml` file:

        **Example `ImageStream`**

        ```yaml
        kind: ImageStream
        apiVersion: image.openshift.io/v1
        metadata:
          annotations:
            opendatahub.io/notebook-image-desc: A custom Jupyter Notebook image
            opendatahub.io/notebook-image-name: My Custom Notebook
          name: my-custom-notebook
          namespace: redhat-ods-applications
          labels:
            app.kubernetes.io/created-by: byon
            opendatahub.io/dashboard: 'true'
            opendatahub.io/notebook-image: 'true'
        spec:
          lookupPolicy:
            local: true
          tags:
            - name: '1.0'
              annotations:
                opendatahub.io/notebook-python-dependencies: '[{"name":"PyTorch","version":"2.2"}]'
                opendatahub.io/notebook-software: '[{"name":"Python","version":"v3.11"}]'
                opendatahub.io/workbench-image-recommended: 'true'
                opendatahub.io/notebook-build-commit: '3e71410'
              from:
                kind: DockerImage
                name: 'quay.io/modh/rocm-notebooks@sha256:199367d2946..b411433ffbb5f0988279b10150020af22db'
              importPolicy:
                importMode: Legacy
              referencePolicy:
                type: Source
        ```

        where:

        -   `opendatahub.io/notebook-image-desc` - A description of the image.
        -   `opendatahub.io/notebook-image-name` - The image name that is displayed in the drop down menu when a user creates a workbench in the OpenShift AI dashboard.
        -   `namespace` - The `redhat-ods-applications` namespace is the default namespace in which the `ImageStream` CR is created.
        -   `labels` - The labels applied to a custom workbench image for dashboard integration.
            -   `app.kubernetes.io/created-by: byon` - Identifies the image as a custom image imported through the dashboard.
            -   `opendatahub.io/notebook-image: 'true'`- Required. Makes the image selectable as a workbench image.
            -   `opendatahub.io/dashboard: 'true'`- Optional. Identifies the image as a dashboard-managed resource.
        -   `annotations` - Annotations that are required if you want to make the image available in the OpenShift AI dashboard.
        -   `name` - The version for the image. You can configure multiple versions for the same image. For this example, the version is 1.0.
        -   `opendatahub.io/notebook-python-dependencies` - An annotation that gives the user information about the Python packages and versions that are pre-installed in the image.
        -   `opendatahub.io/notebook-software` - An annotation that specifies information such as the Python version, Jupyter version, or CUDA version.
        -   `opendatahub.io/workbench-image-recommended` - Specifies whether this version is the default version of the image. Set to `'true'` for the default version, `'false'` for other versions. If only one version exists, set to `'true'`.
        -   `opendatahub.io/notebook-build-commit` - An annotation that references the commit hash’s build commit ID to identify the sources that the specific tag was built from.
        -   `name` \(under `from`\) - The image registry path where the image has been uploaded.
        -   `importPolicy` - Keep the default value of `importMode: Legacy` as shown.
        -   `referencePolicy` - Keep the default value of `type: Source` as shown.
3.  To create the `ImageStream` CR, run the following command, where the `ImageStream` CRD YAML manifest file name is `notebook-image-stream.yaml`:

    ```terminal
    oc apply -f notebook-image-stream.yaml
    ```

4.  Import the image to populate the `ImageStream` status tags, which the OpenShift AI dashboard requires to make the image selectable:

    ```terminal
    oc import-image my-custom-notebook:1.0 -n redhat-ods-applications --confirm
    ```


## Verification

1.  To verify that the `ImageStream` was successfully created, run the following command, where the name of the `ImageStream` is `my-custom-notebook`:

    ```terminal
    oc describe imagestream my-custom-notebook -n redhat-ods-applications
    ```

    You should see output similar to the following example:

    ```yaml
    Name:                   my-custom-notebook
    Namespace:              redhat-ods-applications
    Created:                6 minutes ago
    Labels:                 app.kubernetes.io/created-by=byon
                            opendatahub.io/dashboard=true
                            opendatahub.io/notebook-image=true
    Annotations:            kubectl.kubernetes.io/last-applied-configuration={"apiVersion":"image.openshift.io/v1","kind":"ImageStream","metadata":{"annotations":{"opendatahub.io/notebook-image-desc":"A custom Jupyter Notebook image","opendatahub.io/notebook-image-name":"My Custom Notebook"},"labels":{"app.kubernetes.io/created-by":"byon","opendatahub.io/dashboard":"true","opendatahub.io/notebook-image":"true"},"name":"my-custom-notebook","namespace":"redhat-ods-applications"},"spec":{"lookupPolicy":{"local":true},"tags":[{"annotations":{"opendatahub.io/notebook-python-dependencies":"[{\"name\":\"PyTorch\",\"version\":\"2.2\"}]","opendatahub.io/notebook-software":"[{\"name\":\"Python\",\"version\":\"v3.11\"}]","opendatahub.io/workbench-image-recommended":"true"},"from":{"kind":"DockerImage","name":"quay.io/modh/rocm-notebooks@sha256:199367d2946fc8....8279b10150020af22db"},"importPolicy":{"importMode":"Legacy"},"name":"1.0","referencePolicy":{"type":"Source"}}]}}
    
                            opendatahub.io/notebook-image-desc=A custom Jupyter Notebook image
                            opendatahub.io/notebook-image-name=My Custom Notebook
                            openshift.io/image.dockerRepositoryCheck=2025-03-10T11:02:44Z
    Image Repository:       image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook
    Image Lookup:           local=true
    Unique Images:          1
    Tags:                   1
    
    1.0
      tagged from quay.io/modh/rocm-notebooks@sha256:199367d2946..b411433ffbb5f0988279b10150020af22db
    
      * quay.io/modh/rocm-notebooks@sha256:199367d2946fc8427....1433ffbb5f0988279b10150020af22db
          6 minutes ago
    ```

2.  To determine the URL for your custom image so that you can reference it when you create a workbench:
    1.  Make a note of the values for the `Image Repository` and the `Tags` fields from the `ImageStream` output.

        In the following example, the `Image Repository` value is `image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook` and the `Tags` value is `1.0`:

        ```yaml
        ....
        Image Repository:       image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook
        Image Lookup:           local=true
        Unique Images:          1
        Tags:                   1
        1.0
          tagged from quay.io/modh/rocm-notebooks@sha256:199367d2946..b411433ffbb5f0988279b10150020af22db
        ....
        ```

    2.  Create a fully-formed image URL by combining the values for the `Image Repository` and the `Tags` fields, as shown in the following example:

        ```terminal
        image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0
        ```


## Additional resources

-   [Managing image streams](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/images/managing-image-streams)
-   [Creating images](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/images/creating-images)
