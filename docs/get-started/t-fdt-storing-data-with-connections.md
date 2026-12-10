---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure storage credentials {#t-fdt-storing-data-with-connections}

Add connections to workbenches to connect your project to data inputs and object storage buckets. A connection is a resource that has the configuration parameters needed to connect to a data source or data sink, such as an AWS S3 object storage bucket.

For this tutorial, you run a provided script that creates the following local S4 storage buckets for you:

-   **My Storage** - Use this bucket for storing your models and data. You can reuse this bucket and its connection for your notebooks and model servers.
-   **Pipelines Artifacts** - Use this bucket as storage for your pipeline artifacts. When you create a pipeline server, you need a pipeline artifacts bucket. For this tutorial, create this bucket to separate it from the first storage bucket for clarity.

!!! note
    Although you can use one storage bucket for both storing models and data and for storing pipeline artifacts, this tutorial follows the recommended practice of using separate storage buckets for each purpose.

The provided script also creates a connection to each storage bucket.

If you want to use your own S3-compatible object storage buckets, you can create connections to your own storage instead.

## Additional resources

-   [Run an automated script for local object storage](t-fdt-running-a-script-to-install-storage.md)
-   [Create connections to your own S3-compatible object storage](t-fdt-creating-connections-to-storage.md)
