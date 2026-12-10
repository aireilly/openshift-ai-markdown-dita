---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MCP server credential handling {#mcp-server-credential-handling-reference}

You must configure credentials for the frontier LLM endpoint and, optionally, for your MCP servers and LangGraph agents. Follow secure credential management practices to avoid exposing secrets in notebooks or pipeline output.

**Required credentials**

**Credentials used by the evaluation pipeline**

<table>
<thead>
<tr><th>Credential</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>OPENAI_API_KEY</code></p></td><td><p>Yes</p></td><td><p>API key for the frontier LLM endpoint used by both the teacher and judge models.</p></td></tr>
<tr><td><p><code>LANGGRAPH_API_KEY</code></p></td><td><p>No</p></td><td><p>API key for authenticating with LangGraph agent endpoints. Required only if your agents are configured with authentication.</p></td></tr>
<tr><td><p>Per-model API keys in <code>MODEL_CONFIGS</code></p></td><td><p>No</p></td><td><p>API keys for candidate model endpoints during evaluation. Required when candidate models use authenticated endpoints.</p></td></tr>
</tbody>
</table>

**Secure credential patterns**

Store credentials by using one of the following methods, depending on your deployment environment.

Environment variables through `.env` files
:   For notebook-based workflows, create a `.env` file in the example directory and load it in the notebook. Do not hardcode credentials directly in notebook cells.

    ```bash
    $ cat .env
    OPENAI_API_KEY=<your_api_key>
    TEACHER_MODEL=openai/gpt-5.2
    JUDGE_MODEL=openai/gpt-4o
    ```

    Replace `<your_api_key>` with your actual API key. Add `.env` to your `.gitignore` file to prevent accidental commits.

Kubernetes Secrets
:   For production deployments on Red Hat OpenShift AI, store credentials as Kubernetes Secrets and mount them as environment variables in your workbench or pipeline pods.

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: mcp-eval-credentials
      namespace: <your_namespace>
    type: Opaque
    stringData:
      OPENAI_API_KEY: "<your_api_key>"
      LANGGRAPH_API_KEY: "<your_langgraph_key>"
    ```

    where:

`<your_namespace>`
:   Specifies the namespace where your workbench runs.

`<your_api_key>`
:   Specifies your frontier LLM API key.

`<your_langgraph_key>`
:   Specifies your LangGraph agent API key.

Connection API
:   For platform-integrated credential management, use the OpenShift AI Connection API to store and retrieve credentials.

**MCP server authentication**

The MCP specification standardizes on OAuth 2.1 with PKCE for remote server authentication. The evaluation pipeline currently supports API key-based authentication through environment variables.

!!! note
    The scope of supported MCP server authentication methods include OAuth, API keys, and mTLS

**Credential handling practices to avoid**

Avoid the following practices when handling credentials for the evaluation pipeline:

-   Do not hard code API keys directly in notebook cells. Use environment variables loaded from `.env` files.
-   Do not commit `.env` files or notebooks that contain credentials to version control. Add `.env` to your `.gitignore` file.
-   Do not log credentials in pipeline output. Verify that your MCP server logging configuration does not include authentication headers in log entries.
-   Do not expose secrets in the `MODEL_CONFIGS` dictionary when sharing notebooks. Replace credential values with placeholder references before sharing.
