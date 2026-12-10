---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Cancel and delete jobs {#evalhub-cancel-and-delete-jobs}

Cancel a running evaluation job or permanently delete a job record from the database by using the REST API, the CLI, or the Pyton SDK.

## Prerequisites

-   You have submitted an evaluation job to EvalHub.
-   You have the job ID of the job to cancel or delete.
-   You have `delete` permissions on the `evaluations` virtual resource in the tenant namespace. For more information, see [evalhub-grant-access-to-evalhub.md\#](evalhub-grant-access-to-evalhub.md).

## Procedure

-   Cancel or permanently delete the job by using the REST API:

    -   To cancel a running job with a soft delete, where the job is marked as `cancelled` but the record is preserved for auditing, run the following command:

        ```terminal
        $ curl -X DELETE -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" $EVALHUB_URL/api/v1/evaluations/jobs/<job_id>
        ```

    -   To permanently delete a job record from the database, run the following command with the `hard_delete` query parameter:

        !!! warning
            The `hard_delete` operation permanently removes the job record from the database. This action cannot be undone, and the job results will no longer be available for auditing.

        ```terminal
        $ curl -X DELETE -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" "$EVALHUB_URL/api/v1/evaluations/jobs/<job_id>?hard_delete=true"
        ```

        For both soft and hard deletes, EvalHub cleans up associated `Job` and `ConfigMap` Kubernetes resources in the tenant namespace before updating or removing the record. The server returns `204 No Content` on success.

-   Cancel or permanently delete the job by using the CLI:

    -   To cancel a running job with a soft delete:

        ```terminal
        $ evalhub eval cancel <job_id>
        ```

    -   To permanently delete a job with a hard delete:

        ```terminal
        $ evalhub eval cancel <job_id> --hard
        ```

-   Cancel or permanently delete the job by using the Python SDK:

    -   To cancel a running job with a soft delete:

        ```python
        client.jobs.cancel(job_id)
        ```

    -   To permanently delete a job with a hard delete:

        ```python
        client.jobs.cancel(job_id, hard_delete=True)
        ```


## Verification

-   For a soft delete, verify the job status is `cancelled`:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .status.state
    ```

    Alternatively, use the CLI:

    ```terminal
    $ evalhub eval status <job_id>
    ```

    Alternatively, use the Python SDK:

    ```python
    job = client.jobs.get(job_id)
    print(job.state)
    ```

-   For a hard delete, verify the job returns `404 Not Found`:

    ```terminal
    $ curl -s -o /dev/null -w "%{http_code}" \
        -H "Authorization: Bearer $TOKEN" \
        -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id>
    ```

    The CLI and Python SDK raise an error when retrieving a hard-deleted job, confirming that the record has been removed.
