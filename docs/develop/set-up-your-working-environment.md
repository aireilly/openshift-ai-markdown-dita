---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Set up your working environment for model customization {#set-up-your-working-environment}

To set up your working environment for customizing models, complete these tasks:

1.  For disconnected environments, mirror the Python index.
2.  Start a JupyterLab workbench that is pre-configured to use the Red Hat Python index to run example notebooks.

    !!! note
        The default workbenches provided with the Red Hat OpenShift AI installation are pre-configured to use the Red Hat Python index, except for the **Jupyter \| TensorFlow \| ROCm \| Python 3.12** image. Instead, you must create a custom workbench image based on the Red Hat Ecosystem catalog base image for rhai/base-image-rocm-6.4-rhel9. See the link in the additional resources section.

3.  From your running workbench, import example notebooks.

## Additional resources

-   [Red Hat Ecosystem catalog base image for rhai/base-image-rocm-6.4-rhel9](https://catalog.redhat.com/en/software/containers/rhai/base-image-rocm-6.4-rhel9/697afa29b684f43afdb760ef)
