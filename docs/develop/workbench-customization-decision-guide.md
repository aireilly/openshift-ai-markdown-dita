---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Workbench image customization decision guide {#workbench-customization-decision-guide}

You can customize minimal workbench images using runtime package installation or build-time image customization, depending on your workflow requirements and environment constraints.

## Overview {#overview .section}

The Jupyter CPU universal and Code Server CPU minimal workbench images provide two customization paths: runtime customization and build-time customization. Each approach has different trade-offs for persistence, setup time, and team collaboration. Choose the approach that matches your use case.

## Customization comparison {#customization-comparison .section}

| Aspect | Runtime Customization \(pip/uv\) | Build-Time Customization \(Custom Images\) |
|---|---|---|
| Installation method | Install packages in a running workbench using pip or uv commands in the terminal | Build a Dockerfile that extends the minimal base image and pre-installs packages |
| Setup time | Fast: Install packages in seconds to minutes | Slower: Build image \(5-20 minutes\), push to registry, import to dashboard |
| Persistence | Packages persist while the workbench pod runs. Not persistent across workbench recreation \(stop/delete/recreate\) | Packages baked into image. Fully persistent across all workbench lifecycle operations |
| Version control | No automatic version control. Requires manual documentation of installed packages | Dockerfile and requirements.txt stored in version control. Reproducible builds |
| Team sharing | Each team member installs packages individually. Difficult to ensure consistency | Share custom image across team. Guaranteed consistency |
| Infrastructure requirements | No additional infrastructure. Requires internet access or PyPI mirror | Requires container registry for storing images. Requires build system \(local or CI/CD\) |

## When to use runtime customization {#when-to-use-runtime-customization .section}

| Scenario | Why Runtime Customization Works |
|---|---|
| Quick exploration | Try new libraries or frameworks without committing to a custom image build. Ideal for learning and experimentation. |
| Prototyping | Test different package combinations rapidly during early project phases. Easy to install, test, and remove packages. |
| One-off projects | Projects with unique package requirements that do not need to be shared or reproduced. Faster than building a custom image. |
| Individual developer workflow | Single developer working on personal projects without team collaboration requirements. |
| Temporary package testing | Evaluate packages before deciding whether to add them to a team's custom image. |

## When to use build-time customization {#when-to-use-build-time-customization .section}

| Scenario | Why Build-Time Customization Works |
|---|---|
| Production workflows | Production environments require stable, reproducible package sets. Custom images provide version-locked dependencies. |
| Team standardization | Teams need consistent environments across members. Custom images guarantee everyone uses the same package versions. |
| Long-running projects | Projects span weeks or months and workbenches may be recreated. Custom images eliminate repeated package installations. |
| Complex dependencies | Projects require system libraries, compiled extensions, or intricate package dependency chains. Dockerfile builds handle these complexities. |
| CI/CD integration | Automated pipelines need reproducible environments. Custom images integrate with CI/CD for testing and deployment. |
| Compliance requirements | Organizations need auditable, version-controlled environment definitions. Dockerfiles provide documentation and traceability. |

## Disconnected environment considerations {#disconnected-environment-considerations .section}

| Aspect | Runtime Customization | Build-Time Customization |
|---|---|---|
| Prerequisites | Requires PyPI mirror configured in the disconnected environment for pip and uv to download packages | Requires container image registry mirroring. Build custom images in the disconnected environment or in a connected environment and then mirror |
| Complexity | Moderate: Configure and maintain PyPI mirror with required packages | Higher: Maintain image registry, build infrastructure, and image transfer processes |
| Package availability | Limited to packages available in the PyPI mirror. Must pre-populate mirror with all required packages | All packages included in the image at build time. No runtime dependencies on external repositories |

## Hybrid approach {#hybrid-approach .section}

You can combine both customization methods in a workflow:

1.  Start with runtime customization to explore and prototype
2.  Document the packages you use regularly
3.  Build a custom image with those core packages pre-installed
4.  Use runtime customization on top of the custom image for additional exploration

This hybrid approach balances flexibility and consistency: your team shares a common base \(custom image\) but individuals can install additional packages for experimentation \(runtime customization\).
