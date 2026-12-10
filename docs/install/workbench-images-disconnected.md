---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Workbench images for disconnected environments {#workbench-images-disconnected}

Red Hat OpenShift AI provides workbench images in the disconnected images catalog for installation in environments without direct internet access.

## Overview {#overview .section}

Disconnected environments require mirroring container images to a local registry as part of the Red Hat OpenShift AI installation process. The disconnected images catalog \(`rhoai-disconnected-images.yaml`\) includes all supported workbench images, including the new minimal images introduced in Red Hat OpenShift AI 3.6.

After mirroring workbench images to your local registry, you can create and launch workbenches in the disconnected environment. Runtime customization and build-time customization both require additional configuration to work in disconnected environments.

## Workbench images in disconnected catalog {#workbench-images-in-disconnected-catalog .section}

| Image Name | Status in 3.6 | Notes |
|---|---|---|
| Jupyter CPU universal | Supported \(New\) | Minimal JupyterLab image with Elyra and Kale. Available for x86\_64, aarch64, ppc64le, s390x. |
| Code Server CPU | Supported \(New\) | Minimal VS Code browser image. Available for x86\_64, aarch64, ppc64le, s390x. |
| Jupyter TrustyAI CPU | Deprecated | Stage 1 \(Notice\). No security patches. Available but not recommended for new workbenches. |
| Jupyter PyTorch ROCm | Deprecated | Stage 1 \(Notice\). No security patches. Available but not recommended for new workbenches. |
| Jupyter TensorFlow ROCm | Deprecated | Stage 1 \(Notice\). No security patches. Available but not recommended for new workbenches. |
| Runtime PyTorch ROCm | Deprecated | Stage 1 \(Notice\). No security patches. Available but not recommended for pipeline runtimes. |
| Runtime TensorFlow ROCm | Deprecated | Stage 1 \(Notice\). No security patches. Available but not recommended for pipeline runtimes. |

## Image mirroring process {#image-mirroring-process .section}

Mirror workbench images to your local registry as part of the Red Hat OpenShift AI disconnected installation:

1.  Obtain the disconnected images catalog \(`rhoai-disconnected-images.yaml`\) from the Red Hat OpenShift AI release artifacts
2.  Configure your image mirroring tool \(oc-mirror or equivalent\) with the catalog and your local registry details
3.  Run the mirroring process to copy all images from Red Hat registries to your local registry
4.  Verify that workbench images are available in your local registry
5.  Configure Red Hat OpenShift AI to use your local registry for image pulls

## Runtime customization in disconnected environments {#runtime-customization-in-disconnected-environments .section}

| Requirement | Description |
|---|---|
| PyPI mirror | Configure a PyPI mirror in your disconnected environment to provide Python packages for pip and uv. The mirror must include all packages your users need to install at runtime. |
| pip configuration | Configure pip to use the local PyPI mirror by setting the `PIP_INDEX_URL` environment variable in workbench configurations or by creating a `pip.conf` file in the workbench. |
| uv configuration | Configure uv to use the local PyPI mirror by setting the `UV_INDEX_URL` environment variable or using uv's configuration files. |
| Network access | Workbench pods must have network access to the PyPI mirror. Configure network policies and firewall rules to allow this traffic. |

## Build-time customization in disconnected environments {#build-time-customization-in-disconnected-environments .section}

| Requirement | Description |
|---|---|
| Build system access | Build custom images either in the disconnected environment \(requires build tools and PyPI mirror access\) or in a connected environment and then mirror the built images to the disconnected registry. |
| Base image availability | The Jupyter CPU universal and Code Server CPU base images must be available in the local registry before you can build custom images that extend them. Verify they are mirrored correctly. |
| Custom image mirroring | After building a custom image, push it to the local registry and import it via the Red Hat OpenShift AI dashboard using the local registry URL. |
| PyPI mirror during build | If building in the disconnected environment, configure the build process to use the PyPI mirror for package installation during image builds. Set `PIP_INDEX_URL` in the Dockerfile or build arguments. |

## Verification steps {#verification-steps .section}

After mirroring workbench images to your disconnected environment:

1.  Log in to the Red Hat OpenShift AI dashboard
2.  Navigate to a data science project
3.  Click **Create workbench**
4.  Verify that Jupyter CPU universal and Code Server CPU appear in the **Image selection** dropdown
5.  Create a test workbench using one of the minimal images
6.  Launch the workbench and verify it starts successfully
7.  Test package installation if you configured a PyPI mirror:
    -   Open a terminal in the workbench
    -   Run `pip install package-name` to verify pip can access the PyPI mirror
