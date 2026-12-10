---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a bucket in your object store {#creating-a-bucket}

To create a bucket in your object store from your workbench, use the `create_bucket()` method.

## Prerequisites

-   You have cloned the `odh-doc-examples` repository to your workbench.
-   You have opened the `s3client_examples.ipynb` file in your workbench.
-   You have installed Boto3 and configured an S3 client.

## Procedure

1.  In the notebook file, locate the following instructions to create a bucket:

    ```
    #Create bucket                                                `
    s3_client.create_bucket(Bucket='<bucket_name>')
    ```

2.  Replace `<name_of_the_bucket>` with the name of the bucket that you want to create, as shown in the example, and then run the code cell.

    ```
    #Create bucket
    s3_client.create_bucket(Bucket='aqs43-image-registry')
    ```

    The output displays an HTTP response status code of `200`, indicating a successful request.


## Verification

-   Locate the instructions to list buckets and execute the code cell.

    ```
    for bucket in s3_client.list_bucket()[‘Buckets’]:
        print(bucket[‘Name’])
    ```

    The bucket that you created is displayed in the output.
