---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Explore the Kubeflow Pipeline examples {#explore-the-kubeflow-pipeline-examples}

With the KFP Software Development Kit \(SDK\), you can define custom components and stitch them together into a complete pipeline. The SDK allows you to fully control and automate Docling conversion tasks with specific parameters.

## Prerequisites

-   Install the data processing library as described in [Set up your working environment](set-up-your-working-environment.md).

## About this task

To get started with Kubeflow Pipelines, explore the provided examples. You can download and modify the example code to quickly create a Docling data processing or model training pipeline.

!!! note
    You can build a custom runtime image to ensure that all required Docling dependencies are present for pipeline execution. For information on how to run a Docling pipeline with a custom image, see the Docling Pipeline documentation in the additional resources.

## Procedure

1.  To access the [Kubeflow Pipeline examples](https://github.com/opendatahub-io/data-processing/tree/stable/kubeflow-pipelines), run the following command to clone the [data processing Git repository](https://github.com/opendatahub-io/data-processing/tree/stable):

    ```bash
    git clone https://github.com/opendatahub-io/data-processing -b stable
    ```

2.  Go to the `kubeflow-pipelines` directory, which contains the following tested examples for running Docling as a scalable pipeline. For instructions on how to import, configure, and run the examples, see the [README file](https://github.com/opendatahub-io/data-processing/tree/stable/kubeflow-pipelines) and the Red Hat AI [Working with AI pipelines](pipeline-based-ml-workflows.md) guide.

    -   Standard Pipeline: For converting standard documents that contain text and structured elements. For more information, see the [Standard Conversion Pipelines documentation](https://github.com/opendatahub-io/data-processing/blob/stable/kubeflow-pipelines/docling-standard/README.md).
    -   VLM \(Vision Language Model\): For converting highly complex or difficult-to-parse documents, such as those with custom instructions or complex layouts, or to add image descriptors. For more information, see the [VLM Pipelines documentation](https://github.com/opendatahub-io/data-processing/blob/stable/kubeflow-pipelines/docling-vlm/README.md).

        !!! note
            If you want to use a Red Hat container image in one of the above pipelines, replace the image on [this line](https://github.com/opendatahub-io/data-processing/blob/stable/kubeflow-pipelines/common/constants.py#L8) with [the URL for the Red Hat Docling container image](https://catalog.redhat.com/en/software/containers/rhai/docling-cuda-rhel9/696622c8c7bf8e4b645f4157#overview) and recompile the pipeline that you want to use.
