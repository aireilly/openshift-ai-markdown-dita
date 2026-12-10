---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Connect to your data {#t-hhd-connecting-to-your-data}

A data connection is a resource that has the configuration parameters needed to connect to a data source or data sink, such as an AWS S3 object storage bucket. You can connect a data connection to a workbench or a pipeline for easier access to the data source.

For this tutorial, you will have two data connections that point to two different S3 buckets:

-   **Pipeline Artifacts**: This bucket stores your pipeline artifacts. When you create a pipeline server, you need a pipeline artifacts bucket.
-   **Data**: This bucket holds the PDF documents that the pipeline consumes in the RAG section.

!!! note
    You can also use storage buckets for storing artifacts such as models. For an example, see the [Fraud Detection](learn-openshift-ai-through-a-fraud-detection-example.md) tutorial.

Choose one of the following options:

-   **Use the provided script \(recommended\):** Runs a script that installs a local S3-compatible storage service and creates the data connections automatically. See [Install local object storage with a script](t-hhd-running-a-script-to-install-storage.md).
-   **Use your own S3-compatible object storage:** If you already have S3 buckets you want to use, you can create the connections manually. See [Create connections to your own S3-compatible object storage](t-hhd-creating-connections-to-storage.md).
