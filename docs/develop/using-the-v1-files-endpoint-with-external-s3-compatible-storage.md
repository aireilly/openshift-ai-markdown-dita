---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use the /v1/files endpoint with external S3-compatible storage {#using-the-v1-files-endpoint-with-external-s3-compatible-storage}

After you configure the `remote::s3` provider, you can manage files by using the OpenAI-compatible `/v1/files` endpoint. File content is stored in your S3 bucket, and file metadata is stored in the OGX PostgreSQL metadata store.

## Prerequisites

-   You have configured the `remote::s3` provider for the `/v1/files` endpoint. For more information, see [Configuring an external S3-compatible provider for the /v1/files endpoint](configuring-external-s3-compatible-providers-for-the-files-endpoint.md).
-   The OGX pod is running and the `remote::s3` provider has initialized successfully.
-   You have the `curl` command-line tool installed in the environment from which you run the procedure.
-   You have the service or route URL for the OGX API endpoint, without the `/v1` suffix.
-   You have the API token required to access the OGX endpoint, if your deployment requires authentication.

## Procedure

1.  Open a terminal session in an environment that can reach the OGX API. The OGX service is reachable in the following ways:

    In-cluster access
    :   Run the commands from a pod in the same project as the OGX service, or from a workbench that has network access to the OGX service. The OGX Operator names the service `<distribution-name>-service`. Use that name with port 8321, for example:

        ```terminal
        OGX_URL="http://ogx-service:8321"
        ```

    External access
    :   Expose the OGX service by creating a route, and then run the commands from your local workstation. Use the route URL, for example:

        ```terminal
        OGX_URL="https://ogx-route.example.com"
        ```

    For more information about the correct base URL format and how to find the URL for your deployment, see [OpenAI compatibility for RAG APIs in OGX](openai-compatibility-for-rag-apis-in-ogx.md).

2.  Set the `OGX_URL` environment variable to the URL of your OGX service or route, without the `/v1` suffix. The example commands in this procedure append `/v1` as part of the endpoint path.

3.  If your deployment requires authentication, set the `OGX_TOKEN` environment variable to your API token:

    ```terminal
    $ export OGX_TOKEN="<api_token>"
    ```

4.  Upload a file. The `purpose` form field is required:

    ```terminal
    $ curl -X POST \
      "${OGX_URL}/v1/files" \
      -H "Authorization: Bearer ${OGX_TOKEN}" \
      -F purpose="assistants" \
      -F file="@<path_to_file>"
    ```

    In the previous command, replace `<path_to_file>` with the local path to the file that you want to upload.

    The output is similar to the following example:

    ```json
    {
      "object": "file",
      "id": "file-53b3fd75ca2c421c9a292ac63ff924ce",
      "bytes": 16,
      "created_at": 1778608944,
      "expires_at": null,
      "filename": "test.txt",
      "purpose": "assistants"
    }
    ```

    Note the value of the `id` field. You use this identifier in subsequent operations to refer to the file. The `expires_at` field is `null` for files that do not expire, which is the default behavior for files uploaded with `purpose="assistants"`.

5.  List files:

    ```terminal
    $ curl -X GET \
      "${OGX_URL}/v1/files" \
      -H "Authorization: Bearer ${OGX_TOKEN}"
    ```

    The output is similar to the following example:

    ```json
    {
      "data": [
        {
          "object": "file",
          "id": "file-53b3fd75ca2c421c9a292ac63ff924ce",
          "bytes": 16,
          "created_at": 1778608944,
          "expires_at": null,
          "filename": "test.txt",
          "purpose": "assistants"
        }
      ],
      "has_more": false,
      "first_id": "file-53b3fd75ca2c421c9a292ac63ff924ce",
      "last_id": "file-53b3fd75ca2c421c9a292ac63ff924ce",
      "object": "list"
    }
    ```

    When no files are present, the `data` array is empty and the `first_id` and `last_id` fields contain empty strings.

6.  Retrieve file metadata:

    ```terminal
    $ curl -X GET \
      "${OGX_URL}/v1/files/<file_id>" \
      -H "Authorization: Bearer ${OGX_TOKEN}"
    ```

    In the previous command, replace `<file_id>` with the identifier of the file, which is returned by the upload or list operation.

    The output is similar to the following example:

    ```json
    {
      "object": "file",
      "id": "file-53b3fd75ca2c421c9a292ac63ff924ce",
      "bytes": 16,
      "created_at": 1778608944,
      "expires_at": null,
      "filename": "test.txt",
      "purpose": "assistants"
    }
    ```

7.  Retrieve file content:

    ```terminal
    $ curl -X GET \
      "${OGX_URL}/v1/files/<file_id>/content" \
      -H "Authorization: Bearer ${OGX_TOKEN}" \
      -o <output_path>
    ```

    In the previous command, replace `<output_path>` with the local path where the downloaded file content is saved.

    The endpoint returns the raw bytes of the file. The command does not produce console output when you use the `-o` option. Confirm that the file was downloaded successfully by checking that the output file exists and has the expected size:

    ```terminal
    $ ls -l <output_path>
    ```

    The reported file size matches the `bytes` value returned by the metadata operation.

8.  Delete a file:

    ```terminal
    $ curl -X DELETE \
      "${OGX_URL}/v1/files/<file_id>" \
      -H "Authorization: Bearer ${OGX_TOKEN}"
    ```

    The output is similar to the following example:

    ```json
    {
      "id": "file-53b3fd75ca2c421c9a292ac63ff924ce",
      "object": "file",
      "deleted": true
    }
    ```

    The `deleted` field is set to `true`, confirming that OGX has removed both the file metadata and the underlying S3 object.


## Verification

-   Uploaded files appear in the response from the list operation, with an entry in the `data` array whose `id` field matches the `id` returned by the upload operation, and whose `filename`, `bytes`, and `purpose` fields match the values that you supplied at upload time.
-   Delete operations return a response with `"deleted": true`, and a subsequent list operation does not include the deleted file in the `data` array. The corresponding object is also removed from the underlying S3 bucket.
-   The OGX pod logs record each operation as an HTTP access entry. For example, a successful upload appears in the logs as `"POST /v1/files HTTP/1.1" 200`.

## Additional resources

-   [Ingesting content into a Llama model](ingesting-content-into-a-llama-model.md)
