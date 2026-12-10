---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Available base training images {#about-base-training-images}

The base training images for distributed workloads are optimized with the tools and libraries that you need to run distributed training jobs. You can use the provided base images, or you can create custom images that are specific to your needs.

For information about Red Hat support of training images and packages, see the Supported Configurations Knowledgebase article in the *Additional resources* section.

The following table lists the training images that are installed with Red Hat OpenShift AI by default. These images are AMD64 images, which might not work on other architectures.

**Default training base images**

<table>
<thead>
<tr><th>Image type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Ray CUDA</p></td><td><p>If you are working with compute-intensive models and you want to accelerate the training job with NVIDIA GPU support, you can use the Ray Compute Unified Device Architecture (CUDA) base image to gain access to the NVIDIA CUDA Toolkit. Using this toolkit, you can accelerate your work by using libraries and tools that are optimized for NVIDIA GPUs.</p></td></tr>
<tr><td><p>Ray ROCm</p></td><td><p>If you are working with compute-intensive models and you want to accelerate the training job with AMD GPU support, you can use the Ray ROCm base image to gain access to the AMD ROCm software stack. Using this software stack, you can accelerate your work by using libraries and tools that are optimized for AMD GPUs.</p></td></tr>
<tr><td><p>KFTO CUDA</p></td><td><p>If you are working with compute-intensive models and you want to accelerate the training job with NVIDIA GPU support, you can use the Kubeflow Training Operator CUDA base image to gain access to the NVIDIA CUDA Toolkit. Using this toolkit, you can accelerate your work by using libraries and tools that are optimized for NVIDIA GPUs.</p></td></tr>
<tr><td><p>KFTO ROCm</p></td><td><p>If you are working with compute-intensive models and you want to accelerate the training job with AMD GPU support, you can use the Kubeflow Training Operator ROCm base image to gain access to the AMD ROCm software stack. Using this software stack, you can accelerate your work by using libraries and tools that are optimized for AMD GPUs.</p></td></tr>
</tbody>
</table>

!!! note
    **Ray CPU Workaround for IBM Power \(ppc64le\)**

    To enable Ray workloads on IBM Power architecture, you must use a CPU-only Ray image. Standard GPU-based images are not supported for this architecture. Use the following validated images as your base when creating custom training images for `ppc64le`:

    -   `quay.io/modh/ray:2.52.1-py311-cpu`
    -   `quay.io/modh/ray:2.52.1-py312-cpu`

## Supported configuration for Ray on IBM Power architecture {#supported-configuration-ray-power .section}

The following configuration is validated for running Ray workloads on IBM Power \(`ppc64le`\) without GPU acceleration:

**Ray CPU workaround configuration for IBM Power**

<table>
<thead>
<tr><th>Component</th><th>Supported version</th></tr>
</thead>
<tbody>
<tr><td><p>Architecture</p></td><td><p><code>ppc64le</code> (IBM Power)</p></td></tr>
<tr><td><p>Ray version</p></td><td><p>2.52.1</p></td></tr>
<tr><td><p>Python version</p></td><td><p>3.11, 3.12</p></td></tr>
<tr><td><p>GPU support</p></td><td><p>Not available</p></td></tr>
<tr><td><p>Execution mode</p></td><td><p>CPU-only</p></td></tr>
</tbody>
</table>

**Usage guidelines for IBM Power architecture** \* **Base image:** Use the validated CPU-only images as the foundation for your custom Ray images. \* **Customization:** You can install additional dependencies on top of these images as required for your specific workloads. \* **Recommended use cases:** This configuration is suitable for development, testing, and CPU-based distributed workloads.

If the preinstalled packages that are provided in these images are not sufficient for your use case, you have the following options:

-   Install additional libraries after launching a default image. This option is good if you want to add libraries on an ad hoc basis as you run training jobs. However, it can be challenging to manage the dependencies of installed libraries.
-   Create a custom image that includes the additional libraries or packages. For more information, see *Creating a custom training image*.

<related-links>
&#10;    <link format="html" href="https://access.redhat.com/articles/rhoai-supported-configs-3.x" scope="external">&#10;      <linktext>Supported Configurations for 3.x</linktext>&#10;    </link>&#10;    <link href="creating-a-custom-training-image.md" format="markdown">&#10;      <linktext>Creating a custom training image</linktext>&#10;    </link>&#10;  
</related-links>
