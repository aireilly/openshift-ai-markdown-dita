---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Workbench images {#about-workbench-images}

A workbench image is preinstalled with tools and libraries for model development. You can use the provided images, or an OpenShift AI administrator can create custom images tailored to your needs.

Supported workbench images include the LLM compressor library for optimizing large language models for inference. For more information, see *Supported model compression workflows*.

To provide a consistent, stable platform for your model development, many provided workbench images contain the same version of Python. Most workbench images available on OpenShift AI are pre-built and ready for you to use immediately after OpenShift AI is installed or upgraded.

For information about Red Hat support of workbench images and packages, see *Supported Configurations for 3.x*.

## Administrator control over image visibility {#_administrator_control_over_image_visibility .section}

OpenShift AI includes two types of workbench images:

Pre-installed images
:   Workbench images that are shipped with Red Hat OpenShift AI and managed by the operator. Pre-installed images are displayed on the **Workbench images** admin page with a **Pre-installed** label badge. These images are read-only: you cannot edit or delete them, but you can control their visibility.

Custom images
:   Workbench images imported by administrators to address specific project requirements. Custom images can be imported, edited, enabled, disabled, or deleted.

By default, all pre-installed images are enabled and visible to data scientists when they create workbenches. An administrator can disable individual pre-installed images from the **Workbench images** admin page. Disabled images do not appear in the image selection list when users create workbenches.

Disabling an image does not affect workbenches that were previously created with that image. Those workbenches continue to display the image name and version in the workbench details and edit views.

Visibility settings are stored as the `opendatahub.io/notebook-image-hidden` annotation on `ImageStream` resources. This annotation persists across OpenShift AI operator upgrades because it is applied by the administrator and is not included in the operator’s shipped manifests.

A confirmation warning is displayed if you try to disable the last remaining enabled workbench image. Disabling all images prevents users from creating new workbenches until an image is re-enabled.

<related-links>
&#10;    <link href="../configure/hiding-and-showing-preinstalled-workbench-images.md" format="markdown">&#10;      <linktext>Hiding and showing pre-installed workbench images</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.redhat.com/en/documentation/red_hat_ai_inference_server/3.2/html/red_hat_ai_model_optimization_toolkit/supported-model-compression-workflows_llm-compressor" scope="external">&#10;      <linktext>Supported model compression workflows</linktext>&#10;    </link>&#10;    <link format="html" href="https://access.redhat.com/articles/rhoai-supported-configs-3.x" scope="external">&#10;      <linktext>Supported Configurations for 3.x</linktext>&#10;    </link>&#10;    <link href="../configure/creating-custom-workbench-images-overview.md" format="markdown">&#10;      <linktext>Creating custom workbench images</linktext>&#10;    </link>&#10;  
</related-links>
