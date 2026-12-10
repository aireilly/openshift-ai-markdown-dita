---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the EvalHub agent skills plugin {#evalhub-install-agent-skills}

Install the EvalHub agent skills plugin to enable AI coding agents to discover evaluations, submit jobs, and monitor results through scripted workflows. Use agent skills as an alternative to the MCP server or for script-based and CI workflows.

## Prerequisites

-   You have Python 3.11 or later installed.
-   You have `uv` package installed. Agent skill scripts use PEP 723 inline metadata for automatic dependency resolution.
-   You have network access to an EvalHub service instance.
-   You have an authentication token for your OpenShift cluster.

## About this task

With the plugin, you can use the following skills:

-   `evalhub` is full skill for discovery, evaluation, job lifecycle, and evaluation-driven development workflows.
-   `evalhub-discovery` discovers providers, benchmarks, and collections. Reads agent metadata.
-   `evalhub-eval` submits evaluation jobs against benchmarks or collections.
-   `evalhub-jobs` monitors, waits on, cancels, and fetches logs for evaluation jobs.

## Procedure

1.  Set the required environment variables for your EvalHub instance:

    ```terminal
    $ export EVALHUB_BASE_URL="https://evalhub.apps.<cluster_domain>"
    $ export EVALHUB_TOKEN="$(oc whoami -t)"
    $ export EVALHUB_TENANT="<namespace>"
    ```

    where:

    `<cluster_domain>`
    :   Specifies your OpenShift cluster domain.

    `<namespace>`
    :   Specifies your EvalHub tenant namespace.

    To skip TLS verification for clusters with self-signed certificates, also set `EVALHUB_INSECURE=true`.

2.  Install the agent skills plugin by using one of the following methods:

    -   To install by using the Claude Code plugin marketplace, run the following command:

        ```terminal
        $ claude plugin install evalhub@evalhub
        ```

    -   To install for local development, clone the repository and run the installation script:

        ```terminal
        $ git clone https://github.com/eval-hub/eval-hub-skills
        $ cd eval-hub-skills
        $ make install-all
        ```

        This method symlinks all four skills into `~/.claude/skills/` so that changes to skill source files are reflected immediately without reinstallation.

3.  Optional: If the EvalHub MCP server is also deployed on your cluster, register it alongside agent skills:

    ```terminal
    $ claude mcp add evalhub "$EVALHUB_BASE_URL/mcp" \
      --transport http \
      --header "Authorization: Bearer $EVALHUB_TOKEN" \
      --header "x-tenant: $EVALHUB_TENANT"
    ```

    When both MCP and agent skills are available, the skills prefer MCP resources over Python scripts.

    !!! note
        OpenShift tokens expire. If you receive `401 Unauthorized` errors, refresh your token by running `export EVALHUB_TOKEN="$(oc whoami -t)"` and repeat the registration command.


## Verification

-   Run a discovery command to confirm that agent skills can connect to your EvalHub instance:

    ```terminal
    $ uv run ~/.claude/skills/evalhub/scripts/evalhub_providers.py --agent 2>/dev/null
    ```

    The command returns JSON output listing all registered evaluation providers with their agent metadata. If the command returns an error, verify that your environment variables are set correctly and that you have network access to the EvalHub service.
