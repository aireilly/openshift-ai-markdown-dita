---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OCI-based model storage {#using-oci-containers-for-model-storage}

As an alternative to storing a model in an S3 bucket or URI, you can upload models to Open Container Initiative \(OCI\) containers. Deploying models from OCI containers is also known as modelcars in KServe.

Using OCI containers for model storage can help you:

-   Reduce startup times by avoiding downloading the same model multiple times.
-   Reduce disk space usage by reducing the number of models downloaded locally.
-   Improve model performance by allowing pre-fetched images.

Using OCI containers for model storage involves the following tasks:

-   Storing a model in an OCI image.
-   Deploying a model from an OCI image by using either the user interface or the command line interface. To deploy a model by using:
    -   The user interface, see *Deploying models on the model serving platform*.
    -   The command line interface, see *Deploying a model stored in an OCI image by using the CLI*.

## Additional resources

-   [Deploying models on the model serving platform](deploying-models-on-the-model-serving-platform.md)
-   [Deploying a model stored in an OCI image by using the CLI](deploying-model-stored-in-oci-image-cli.md)
