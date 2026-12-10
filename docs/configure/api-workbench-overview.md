---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Custom workbench from a CRD {#api-workbench-overview}

In Red Hat OpenShift AI, a workbench is an isolated area where a data scientist can examine and work with ML models. When you create a workbench, you specify a workbench image. OpenShift AI provides a selection of default workbench images that you can choose from. Each image is optimized with the tools and libraries that a data scientist needs for model development.

As a cluster administrator, you can create a custom image, for example, if a data scientist on your team requires a specific version of a library that is different from the version provided in a default image.

You have the following options for creating workbenches and custom images:

-   As an OpenShift cluster administrator, you can create a custom image and a workbench by using OpenShift AI Custom Resource Definitions \(CRDs\) and the OpenShift CLI \(`oc`\) as described in this guide.
-   As an OpenShift cluster administrator, you can use OpenShift APIs to create resources, such as a custom image. You can programmatically call the APIs through HTTP GET methods in your code, a Bash script, or a Python script.
-   As any OpenShift AI user, you can use the OpenShift AI dashboard to create workbenches and select images.

<related-links>
&#10;    <link format="html" href="https://access.redhat.com/articles/rhoai-supported-configs-3.x" scope="external">&#10;      <linktext>Supported Configurations for 3.x</linktext>&#10;    </link>&#10;    <link href="creating-custom-workbench-images-overview.md" format="markdown">&#10;      <linktext>Creating custom workbench images</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/image_apis/image-apis#imagestream-image-openshift-io-v1-1" scope="external">&#10;      <linktext>ImageStream entry in the OpenShift API Reference</linktext>&#10;    </link>&#10;    <link href="../develop/create-a-workbench.md" format="markdown">&#10;      <linktext>Using project workbenches</linktext>&#10;    </link>&#10;  
</related-links>
