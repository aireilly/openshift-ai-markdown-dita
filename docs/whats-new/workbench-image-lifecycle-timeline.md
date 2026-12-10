---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Workbench image lifecycle stages and deprecation timeline {#workbench-image-lifecycle-timeline}

Red Hat OpenShift AI uses a three-stage lifecycle policy for workbench images, providing clear timelines and migration paths as images are deprecated and removed from the product.

## Overview {#overview .section}

The workbench image lifecycle policy defines three stages that images progress through from initial deprecation notice to final removal from the product. This policy gives users time to migrate to supported images while reducing the maintenance overhead and security vulnerability surface of the out-of-the-box workbench image portfolio.

## Three-stage lifecycle policy {#three-stage-lifecycle-policy .section}

| Stage | Name | Status and User Impact | Engineering Actions |
|---|---|---|---|
| 1 | Notice | Images marked "Deprecated" in dashboard. Fully functional and launchable. No security patches or bug fixes. Existing workbenches continue to run. | Deprecation badges added to UI. Documentation updated. No code changes to images. |
| 2 | Hiding and Offboarding | Images removed from dashboard workbench creation UI \(new workbench creation blocked\). Marked "Outdated" if referenced. Existing workbenches continue to run without support. | Images removed from dashboard image lists. Latest tags stopped. CI/CD build pipelines offboarded. |
| 3 | Sunset | Images removed from product manifests and container registries. Existing workbenches may fail if they attempt to pull the image. | Images removed from release manifests. Container registry cleanup. Documentation archived. |

## Deprecation timeline for Red Hat OpenShift AI 3.6-3.8 {#deprecation-timeline-for-red-hat-openshift-ai-3.6-3.8 .section}

| Image Name | 3.6 \(GA\) | 3.7 \(Future\) | 3.8 \(Future\) |
|---|---|---|---|
| Jupyter TrustyAI CPU | Stage 1 \(Notice\) | Stage 2 \(Hiding\) | Stage 3 \(Sunset\) |
| Jupyter PyTorch ROCm | Stage 1 \(Notice\) | Stage 2 \(Hiding\) | Stage 3 \(Sunset\) |
| Jupyter TensorFlow ROCm | Stage 1 \(Notice\) | Stage 2 \(Hiding\) | Stage 3 \(Sunset\) |
| Runtime PyTorch ROCm | Stage 1 \(Notice\) | Stage 2 \(Hiding\) | Stage 3 \(Sunset\) |
| Runtime TensorFlow ROCm | Stage 1 \(Notice\) | Stage 2 \(Hiding\) | Stage 3 \(Sunset\) |
| Jupyter CPU universal | Introduced \(Supported\) | Supported | Supported |
| Code Server CPU | Introduced \(Supported\) | Supported | Supported |

Red Hat OpenShift AI 3.7 deprecates 13 additional legacy images \(Stage 1\) while moving the 5 images listed above to Stage 2 \(removed from UI\). By version 3.8, all legacy images reach Stage 3 \(Sunset\), leaving only 2 core images: Jupyter CPU universal and Code Server CPU.

!!! note
    The Jupyter minimal ROCm image is not included in the deprecation timeline because distributed training images depend on it as a base layer.

## Portfolio consolidation benefits {#portfolio-consolidation-benefits .section}

| Metric | Impact |
|---|---|
| Build pipeline reduction | 85% reduction in CI/CD build pipelines \(from 18 images to 2 core images\) |
| CVE support surface reduction | 81% reduction in security vulnerability tracking and patching surface |
| Maintenance overhead | Significant reduction in image update, testing, and release coordination effort |
| User flexibility | Maintained through runtime customization \(pip/uv\) and build-time customization \(custom images\) |

## Migration recommendations by lifecycle stage {#migration-recommendations-by-lifecycle-stage .section}

| Stage | Urgency | Recommended Action |
|---|---|---|
| Stage 1 \(Notice\) | Plan migration | Existing workbenches continue to function. Plan migration to Jupyter CPU universal or Code Server CPU. Document current package requirements. Test migration on non-production workbenches. |
| Stage 2 \(Hiding\) | Execute migration | New workbench creation is blocked for deprecated images in the UI. Migrate existing workbenches to supported images. Build custom images if needed for specific package requirements. |
| Stage 3 \(Sunset\) | Complete migration | Deprecated images are removed. All workbenches must use supported images. Recreating a workbench that used a sunset image requires selecting a new image. |
