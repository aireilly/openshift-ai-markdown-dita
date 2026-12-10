---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Minimal workbench images and legacy image deprecation {#release-note-minimal-images-deprecation-3-6}

Red Hat OpenShift AI 3.6 introduces two new minimal workbench images and deprecates five legacy images as the first phase of simplifying the notebook image portfolio.

## New minimal workbench images {#new-minimal-workbench-images .section}

Red Hat OpenShift AI 3.6 introduces two new CPU-based minimal workbench images designed for flexibility and customization:

-   **Jupyter CPU universal**: A dual-mode image that serves as both an interactive JupyterLab workbench and an Elyra pipeline runtime. This image includes JupyterLab, Elyra, Kale, and the full JupyterLab extension set, but contains no data science framework libraries, allowing you to install only the packages your project requires.

-   **Code Server CPU**: A minimal code-server-based development environment with Python 3.12, terminal tooling, and no data science packages. This image provides a familiar code editor interface for users who prefer code-server over Jupyter notebooks.


Both images support all four CPU architectures: x86\_64, aarch64, ppc64le, and s390x.

These minimal images use the AIPCC CPU base image and follow hermetic build practices with digest-pinned dependencies. You can customize them at runtime by installing packages with `pip`, or build custom images from these minimal bases for persistent, team-wide standardization.

## Deprecated workbench images {#deprecated-workbench-images .section}

Red Hat OpenShift AI 3.6 deprecates the following five legacy workbench images:

-   Jupyter TrustyAI CPU \(`odh-trustyai-notebook`\)

-   Jupyter PyTorch ROCm \(`jupyter-rocm-pytorch`\)

-   Jupyter TensorFlow ROCm \(`jupyter-rocm-tensorflow`\)

-   Runtime PyTorch ROCm \(`runtime-rocm-pytorch`\)

-   Runtime TensorFlow ROCm \(`runtime-rocm-tensorflow`\)


!!! note
    The Jupyter minimal ROCm image is NOT deprecated because distributed training images depend on it as a base layer.

Deprecated images remain functional and launchable in Red Hat OpenShift AI 3.6, but display a deprecation badge in the workbench creation UI. These images no longer receive security patches.

If you currently use a deprecated image, migrate to one of the new minimal images and install the required packages at runtime or build a custom image. For migration guidance, see the "Migrate from deprecated workbench images" topic in the product documentation.

## Disconnected environment support {#disconnected-environment-support .section}

The new minimal workbench images are available for disconnected Red Hat OpenShift AI installations. The images are included in the `rhoai-disconnected-images.yaml` catalog with digest-pinned references for mirroring.

For runtime package customization in disconnected environments, configure a PyPI mirror accessible from your cluster. For build-time customization, mirror the minimal base images to your internal image registry.
