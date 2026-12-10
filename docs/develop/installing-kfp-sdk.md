---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the Kubeflow Pipelines SDK {#installing-kfp-sdk}

Install the Kubeflow Pipelines SDK to interact with the AI Pipelines REST API programmatically.

## Prerequisites

-   You have Python 3.11 or later installed in your environment.

## Procedure

1.  Open a terminal in your environment.

2.  Install the Kubeflow Pipelines SDK:

    ```terminal
    pip install kfp
    ```

    !!! note
        The Kubeflow Pipelines SDK version should be compatible with the Kubeflow Pipelines version used by OpenShift AI.


## Verification

-   Verify that the SDK is installed:

    ```terminal
    python -c "import kfp"
    ```

    The command outputs the installed KFP SDK version.


## Next steps

-   [Authenticating the Kubeflow Pipelines SDK with a pipeline server](authenticating-kfp-sdk-with-pipeline-server.md).
