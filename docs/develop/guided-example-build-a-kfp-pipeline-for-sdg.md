---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Guided examples - Build a KFP pipeline for SDG {#guided-example-build-a-kfp-pipeline-for-sdg}

You can generate synthetic data for domain-specific model customization by using a Kubeflow Pipeline \(KFP\) on Red Hat OpenShift AI, as shown in the following examples.

## Prerequisites

-   Install the Synthetic Data Generation \(SDG\) Hub library as described in [Set up your working environment](set-up-your-working-environment.md).

## About this task

**Domain Customization Data Generation using Kubeflow Pipelines**

The [Domain Customization Data Generation using Kubeflow Pipelines \(KFP\) example](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/domain_customization_kfp_pipeline) demonstrates how to generate synthetic data for domain-specific model customization by using Kubeflow Pipelines.

## Procedure

1.  Run the following command to clone the \(org-name\) AI examples repository that includes the KFP pipeline for knowledge tuning example.

    ```bash
    git clone https://github.com/red-hat-data-services/red-hat-ai-examples
    ```

2.  Navigate to the `examples/domain_customization_kfp_pipeline` directory.

3.  Follow the instructions in the README file to run the example:

    1.  Configure an environment variable \(`.env`\) file, provide your model endpoint, and store the file as a Kubernetes secret. The KFP pipeline consumes the secret as environment variables.

    2.  Generate the KFP pipeline YAML file.

    3.  Upload the YAML file to OpenShift AI and deploy the pipeline.


## Verification

The example pipeline generates three types of document augmentations and four types of QA on top of 3 augmentation and 1 original document. It stores the generated data in the Cloud Object Storage \(COS\) bucket that is linked through the pipeline server.
