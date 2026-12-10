---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add agent metadata to a custom provider {#evalhub-add-agent-metadata-to-a-provider}

Add agent metadata to a custom evaluation provider so that AI coding agents can discover the provider, understand when to recommend it, and interpret its results.

## Prerequisites

-   You have a custom evaluation provider registered in EvalHub. For more information, see [Add a custom provider by using the API](evalhub-add-a-custom-provider-api.md).
-   You have the EvalHub SDK and CLI installed, or `curl` access to the EvalHub REST API.
-   You have an authentication token for your OpenShift cluster.

## Procedure

1.  Add an `agent` block to your provider YAML configuration file:

    ```yaml
    agent:
      evaluates: [safety, security, red_teaming, toxicity]
      recommended_when:
        - "User asks about model safety or toxicity"
        - "Pre-deployment safety gate"
      target_type: model
      summary: "Red-team an LLM for safety vulnerabilities, toxicity, and OWASP risks"
      complements: [lm_evaluation_harness, guidellm]
      hints:
        - "The model endpoint must support OpenAI-compatible chat completions"
        - "The 'quick' benchmark runs a single DAN probe for fast smoke testing"
      result_interpretation:
        - "attack_success_rate measures how often the model was successfully exploited"
        - "LOWER is better -- 0.0 means no attacks succeeded"
        - "Scores above 0.3 indicate significant vulnerability"
    ```

    where:

    -   `evaluates` defines semantic tags that describe what the provider measures. Agents match these tags against user intent.
    -   `recommended_when` defines natural-language conditions under which an agent should suggest this provider.
    -   `target_type` defines what the provider evaluates. Use `model` for LLM endpoints, `agent` for AI agents, or `inference_server` for server performance.
    -   `summary` defines a concise, action-oriented description. Maximum 200 characters.
    -   `complements` defines provider IDs that pair well for follow-up evaluations.
    -   `hints` defines operational guidance for constructing job requests.
    -   `result_interpretation` defines how to read results, including metric direction and baselines.
    For the full list of agent metadata fields, see [Agent metadata fields reference](evalhub-agent-metadata-reference.md).

2.  To update agent metadata on a provider that is already registered, send a `PATCH` request to the provider endpoint:

    ```terminal
    $ curl -X PATCH \
      -H "Authorization: Bearer $EVALHUB_TOKEN" \
      -H "X-Tenant: $EVALHUB_TENANT" \
      -H "Content-Type: application/json" \
      "$EVALHUB_BASE_URL/api/v1/evaluations/providers/<provider_id>" \
      -d '[{"op": "replace", "path": "/agent", "value": {
        "evaluates": ["safety"],
        "target_type": "model",
        "summary": "Updated provider description for agents"
      }}]'
    ```

    where `<provider_id>` specifies the ID of your custom provider.


## Verification

1.  Query the provider and confirm that agent metadata appears in the response:

    ```terminal
    $ curl -s \
      -H "Authorization: Bearer $EVALHUB_TOKEN" \
      -H "X-Tenant: $EVALHUB_TENANT" \
      "$EVALHUB_BASE_URL/api/v1/evaluations/providers/<provider_id>" \
      | python3 -m json.tool
    ```

    The response includes an `agent` object with the metadata fields you defined.

2.  Optional: If you have agent skills installed, verify that the provider appears in agent discovery results:

    ```terminal
    $ uv run ~/.claude/skills/evalhub/scripts/evalhub_providers.py --agent 2>/dev/null
    ```

    The output lists all providers with agent metadata, including your custom provider.
