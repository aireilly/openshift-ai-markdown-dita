---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Export evaluation results to an OCI registry {#evalhub-export-evaluation-results-to-oci-registry}

EvalHub can export evaluation artifacts, such as logs, metrics, and outputs, by pushing artifacts to an Open Container Initiative \(OCI\) compatible registry for long-term storage and traceability.

## Prerequisites

-   You have access to an OCI-compatible container registry such as Quay.io.
-   You have registry credentials for the OCI registry.

## Procedure

1.  Create a `kubernetes.io/dockerconfigjson` Secret with your registry credentials:

    ```terminal
    $ oc create secret docker-registry oci-registry-credentials \
        --docker-server=quay.io \
        --docker-username=<user_name> \
        --docker-password=<password> \
        -n <namespace>
    ```

2.  When you submit an evaluation job, include an `exports` block in the job submission body:

    Example OCI export configuration in a job submission:

    ```json
    "benchmarks": [
      {
        "provider_id": "lm_evaluation_harness",
        "benchmark_id": "mmlu"
      }
    ],
    "exports": {
      "oci": {
        "coordinates": {
          "oci_host": "quay.io",
          "oci_repository": "my-org/eval-results"
        },
        "k8s": {
          "connection": "oci-registry-credentials"
        }
      }
    }
    ```

    where:

    -   `oci.coordinates.oci_host` defines the OCI registry hostname.
    -   `oci.coordinates.oci_repository` defines the repository path within the registry.
    -   `oci.k8s.connection` defines the name of the Secret containing the registry credentials.

        For the full job submission request, see [Submit an evaluation job](evalhub-submit-an-evaluation-job.md).

        Results artifact from the evaluation frameworks are stored as OCI artifacts with separate layers, allowing selective access to specific outputs.


## Verification

1.  After the job completes, retrieve the OCI artifact reference from the job results:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq '.results.benchmarks[0].artifacts'
    ```

2.  Verify the artifact exists in the registry by using `skopeo`:

    ```terminal
    $ skopeo inspect --creds <user_name>:<password> docker://quay.io/my-org/eval-results:<tag>
    ```

    The tag is in the format `evalhub-<hash>`, where the hash is derived from the job ID, provider, and benchmark. You can find the full OCI reference, including the tag, in the job results.
