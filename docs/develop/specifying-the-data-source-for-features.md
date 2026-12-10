---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Specify the data source for features {#specifying-the-data-source-for-features}

As an ML engineer or a data scientist, you must specify the data source for the features that you want to define.

## Prerequisites

-   You know the location of the data source for your ML workflow.

## About this task

The data source differs depending on whether you are using an offline store, for batch data and training data sets, or an online store, for model inference. Optionally, you can use a Parquet or a Delta-formatted file as the data source. You can specify a local file or a file in storage, such as Amazon Simple Storage Service \(S3\).

For offline stores, specify a batch data source. You can specify a data warehouse, such as BigQuery, Snowflake, Redshift, or a data lake, such as Amazon S3 or Google Cloud Platform \(GCP\). You can use Feature Store to ingest and query data across both types of data sources.

For online stores, specify a database backend, such as Redis, GCP Datastore, or DynamoDB.

## Procedure

1.  In the editor of your choice, create a new Python file.

2.  At the beginning of the file, specify the data source for the features that you want to define within the file.

    For example, use the following code to specify the data source as a Parquet-formatted file:

    ```python
    from feast import FileSource
    from feast.data_format import ParquetFormat
    
    parquet_file_source = FileSource(
        file_format=ParquetFormat(),
        path="file:///feast/customer.parquet",
    )
    ```

3.  Save the file.
