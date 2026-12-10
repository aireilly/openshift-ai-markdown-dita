---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Create custom workbench images {#creating-custom-workbench-images-overview}

Red Hat OpenShift AI includes a selection of default workbench images that a data scientist can select when they create or edit a workbench. You can control the visibility of pre-installed images and import custom images tailored to your project requirements.

In addition to pre-installed images, you can import a custom workbench image. Custom images are useful when you want to add libraries that data scientists often use, or when you need a specific library version that differs from the default image. Custom workbench images are also useful when your data scientists require operating system packages or applications. Data scientist users do not have root access, so they cannot install these packages directly in their running environment.

A custom workbench image is a container image that you build using a Containerfile or Dockerfile, starting from an existing base image and adding your required elements.

You have the following options for creating a custom workbench image:

-   Start from one of the default images, as described in *Creating a custom image from a default OpenShift AI image*.
-   Create your own image by following the guidelines for making it compatible with OpenShift AI, as described in *Creating a custom image from your own image*.

!!! important
    Red Hat supports importing custom workbench images into OpenShift AI but does not support the contents of custom images. You are responsible for ensuring that your custom images produce usable workbenches.

<related-links>
&#10;    <link href="creating-a-custom-image-from-default-image.md" format="markdown">&#10;      <linktext>Creating a custom image from a default OpenShift AI image</linktext>&#10;    </link>&#10;    <link href="creating-a-custom-image-from-your-own-image.md" format="markdown">&#10;      <linktext>Creating a custom image from your own image</linktext>&#10;    </link>&#10;    <link format="html" href="https://access.redhat.com/articles/rhoai-supported-configs-3.x" scope="external">&#10;      <linktext>Supported Configurations for 3.x</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/images/creating-images" scope="external">&#10;      <linktext>Red Hat OpenShift Container Platform - Creating Images</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/images/creating-images#creating-images" scope="external">&#10;      <linktext>Red Hat OpenShift Service on AWS - Creating images</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.docker.com/engine/reference/builder/" scope="external">&#10;      <linktext>Dockerfile reference documentation</linktext>&#10;    </link>&#10;  
</related-links>
