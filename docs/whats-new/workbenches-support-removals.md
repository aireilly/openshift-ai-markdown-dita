---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Deprecated workbench images {#deprecated-workbench-images-3-6}

Five workbench images are deprecated in Red Hat OpenShift AI 3.6. You can continue using these images in 3.6, but they no longer receive security patches.

Deprecated images in Red Hat OpenShift AI 3.6:

-   Jupyter TrustyAI CPU
-   Jupyter PyTorch ROCm
-   Jupyter TensorFlow ROCm
-   Runtime PyTorch ROCm
-   Runtime TensorFlow ROCm

!!! note
    The Jupyter minimal ROCm image is NOT deprecated in Red Hat OpenShift AI 3.6 because distributed training images depend on it as a base layer. This image remains supported.

What deprecation means in Red Hat OpenShift AI 3.6:

-   Deprecated images remain functional, and you can launch new workbenches using them.
-   Existing workbenches using deprecated images continue to run without interruption.
-   Deprecated images no longer receive security patches or bug fixes.
-   The Red Hat OpenShift AI dashboard displays deprecation badges on these images in workbench creation and management interfaces.

Replacement paths:

-   Migrate to the Jupyter CPU universal minimal workbench image and install required packages at runtime using pip.
-   Migrate to the Code Server CPU minimal workbench image if you prefer a code-server development environment.
-   Build custom workbench images from the Jupyter CPU universal or Code Server CPU base images with your required packages pre-installed.
