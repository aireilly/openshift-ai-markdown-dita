---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the EvalHub SDK and CLI {#evalhub-install-the-evalhub-sdk-and-cli}

Install the EvalHub Python SDK and command-line interface \(CLI\) to interact with EvalHub from your local environment or workbench. The SDK provides a Python client library for programmatic access, while the CLI provides the `evalhub` command for terminal-based workflows.

## Prerequisites

-   You have Python 3.11 or later installed.
-   You have network access to install Python packages from PyPI.
-   For cluster workflows, you have deployed EvalHub. For more information, see [evalhub-deploy-with-the-trustyai-operator.md\#](evalhub-deploy-with-the-trustyai-operator.md).
-   For local mode workflows, you do not need a cluster deployment. Install the SDK with the `server` extra and start the local server as described in [evalhub-run-evaluations-in-local-mode.md](evalhub-run-evaluations-in-local-mode.dita).

## Procedure

1.  Install the EvalHub SDK with CLI support:

    ```terminal
    $ pip install "eval-hub-sdk[cli]"
    ```

    To install only the Python SDK without the CLI, run:

    ```terminal
    $ pip install "eval-hub-sdk[client]"
    ```

    !!! note
        To run EvalHub in local mode on a workstation, install the `server`, `adapter`, and `cli` extras together. Local mode requires `eval-hub-sdk` 0.4.3 or later.

        ```terminal
        $ pip install "eval-hub-sdk[server,adapter,cli]"
        ```

        For the full local mode procedure, see [evalhub-install-the-evalhub-sdk-and-cli.md](evalhub-install-the-evalhub-sdk-and-cli.md).

2.  Configure the CLI to connect to your EvalHub server:

    ```terminal
    $ evalhub config set base_url https://<evalhub_route>
    $ evalhub config set tenant <namespace>
    ```

    where:

    -   `base_url` defines the URL of your EvalHub server route.
    -   `tenant` defines the namespace where your evaluation jobs will run.
3.  Set your authentication token:

    ```terminal
    $ export TOKEN=$(oc create token <serviceaccount> -n <namespace>)
    $ evalhub config set token $TOKEN
    ```

    Replace `<serviceaccount>` with the name of a ServiceAccount that has EvalHub access. For more information about granting access, see [evalhub-grant-access-to-evalhub.md\#](evalhub-grant-access-to-evalhub.md).


## Verification

-   Verify the CLI can connect to EvalHub:

    ```terminal
    $ evalhub health
    ```

    Example output:

    ```json
    {
      "status": "healthy",
      "timestamp": "2026-06-03T10:00:00Z",
      "version": "0.3.0"
    }
    ```

-   List available evaluation providers:

    ```terminal
    $ evalhub providers list
    ```


<related-links>
&#10;    <link format="dita" href="evalhub-run-evaluations-in-local-mode.dita" scope="local"/>&#10;    <link href="evalhub-submit-an-evaluation-job.md" format="markdown"/>&#10;    <link href="evalhub-list-providers-and-benchmarks.md" format="markdown"/>&#10;  
</related-links>
