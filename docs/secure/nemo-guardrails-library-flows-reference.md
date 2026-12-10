---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Understand NeMo library flows and dependencies {#nemo-guardrails-library-flows-reference}

Review all available flows in the NeMo Guardrails library. Use these flows to configure input rails, output rails, and retrieval rails in your NeMo Guardrails configuration.

!!! note
    To ensure fully supported AI interactions, Red Hat OpenShift AI provides a curated set of NeMo Guardrails flows in comparison to the raw upstream version. A number of the upstream flows depend on third-party, closed source, paid endpoints. As such, these flows are unsupported and have been removed from the OpenShift AI version.

## Library flow table columns {#_library_flow_table_columns .section}

The following sections describe the meaning of each column in the library flows tables.

Library
:   The **Library** column indicates which library within the NeMo Guardrails repository provides the corresponding flow. To see the source code for a flow, navigate to the specified directory inside `nemoguardrails/library` in the [NeMo Guardrails repository](https://github.com/NVIDIA/NeMo-Guardrails). For example, the `self_check` library is located at `nemoguardrails/library/self_check`.

Requires a configured LLM
:   Flows marked with ✓ in this column use `llm_call()` to invoke an LLM from your `config.models`. These flows have the following characteristics:

    -   Require an LLM to be configured in `config.yml` under the `models` section.
    -   Make LLM API calls. For example, to OpenAI, Azure OpenAI, or local LLM servers.
    -   May incur costs depending on your LLM provider.
    -   Performance depends on LLM latency and quality.
    -   Examples: Self-check rails, hallucination detection, content safety via LLM.

        Flows marked with ✗ do not require an LLM configuration.


Requires external server calls
:   Flows marked with ✓ in this column make network calls to external services or APIs **other than the configured LLMs**. These flows have the following characteristics:

    -   Require network connectivity to external services beyond your LLM provider.
    -   May need additional configuration such as API keys, service endpoints, or credentials.
    -   Have external service dependencies that must be available.
    -   Examples: GLiNER server calls.

        Flows marked with ✗ do not make network calls to external services or APIs other than the configured LLMs.


Self-contained flows
:   Flows that are marked with ✗ in **both** the **Requires a configured LLM** and **Requires external server calls** columns are fully self-contained. They have the following characteristics:

    -   Work entirely offline with no network required.
    -   Do not require LLM configuration.
    -   Examples: Regex-based checks, sensitive data detection using Presidio

Example configurations
:   The **Example configurations** column provides locations of example configurations that use the specified flow. To view the examples, navigate to the specified directory within the [NeMo Guardrails repository](https://github.com/NVIDIA/NeMo-Guardrails).

## Input Rails {#_input_rails .section}

Input rails are flows that validate user input before it is processed by the LLM. Configure these flows in `rails.input.flows` in your `config.yml` file.

**Input rails**

<table>
<thead>
<tr><th>Flow Name</th><th>Library</th><th>Requires a configured LLM</th><th>Requires external server calls</th><th>Description</th><th>Example configurations</th></tr>
</thead>
<tbody>
<tr><td><p><code>content safety check input</code></p></td><td><p><code>nemoguardrails/library/content_safety</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Check input for content safety using an LLM.</p></td><td><p><code>examples/configs/nemoguards</code></p><p><code>examples/configs/content_safety</code></p><p><code>examples/configs/nemoguards_cache</code></p><p><code>examples/configs/content_safety_multilingual</code></p><p><code>examples/configs/content_safety_local</code></p><p><code>examples/configs/content_safety_api_keys</code></p><p><code>examples/configs/gs_content_safety/config</code></p><p><code>examples/configs/content_safety_vision</code></p><p><code>examples/configs/content_safety_reasoning</code></p></td></tr>
<tr><td><p><code>gliner detect pii on input</code></p></td><td><p><code>nemoguardrails/library/gliner</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Check if the user input has PII using GLiNER.</p></td><td><p><code>examples/configs/gliner/pii_detection</code></p></td></tr>
<tr><td><p><code>gliner mask pii on input</code></p></td><td><p><code>nemoguardrails/library/gliner</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Mask any detected PII in the user input using GLiNER.</p></td><td><p><code>examples/configs/gliner/pii_masking</code></p></td></tr>
<tr><td><p><code>guardrailsai check input</code></p></td><td><p><code>nemoguardrails/library/guardrails_ai</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check input text using relevant Guardrails AI validators.</p></td><td><p><code>examples/configs/guardrails_ai</code></p></td></tr>
<tr><td><p><code>llama guard check input</code></p></td><td><p><code>nemoguardrails/library/llama_guard</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Check input using Llama Guard.</p></td><td><p><code>examples/configs/llama_guard</code></p></td></tr>
<tr><td><p><code>regex check input</code></p></td><td><p><code>nemoguardrails/library/regex</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check if the user input matches any forbidden regex patterns.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>self check input</code></p></td><td><p><code>nemoguardrails/library/self_check/input_check</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Use the LLM to check if input should be allowed.</p></td><td><p><code>examples/configs/llm/vertexai</code></p></td></tr>
<tr><td><p><code>detect sensitive data on input</code></p></td><td><p><code>nemoguardrails/library/sensitive_data_detection</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check if the user input has any sensitive data using Presidio.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>mask sensitive data on input</code></p></td><td><p><code>nemoguardrails/library/sensitive_data_detection</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Mask any sensitive data found in the user input using Presidio.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>topic safety check input</code></p></td><td><p><code>nemoguardrails/library/topic_safety</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Check input for topic safety using an LLM.</p></td><td><p><code>examples/configs/nemoguards</code></p><p><code>examples/configs/nemoguards_cache</code></p><p><code>examples/configs/topic_safety</code></p></td></tr>
<tr><td><p><code>hf classifier check input $classifier=&lt;name&gt;</code></p></td><td><p><code>nemoguardrails/library/hf_classifier</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Check input using a named HuggingFace classifier. The <code>$classifier</code> parameter specifies which named classifier to use from the <code>rails.config.hf_classifier</code> configuration. Requires an external server when using <code>vllm</code>, <code>kserve</code>, or <code>fms</code> engines.</p></td><td><p>N/A</p></td></tr>
</tbody>
</table>

## Output Rails {#_output_rails .section}

Output rails are flows that validate LLM output before it is returned to the user. Configure these flows in `rails.output.flows` in your `config.yml` file.

**Output rails**

<table>
<thead>
<tr><th>Flow Name</th><th>Library</th><th>Requires a Configured LLM</th><th>Requires External Server Calls</th><th>Description</th><th>Example Configs</th></tr>
</thead>
<tbody>
<tr><td><p><code>content safety check output</code></p></td><td><p><code>nemoguardrails/library/content_safety</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Check output for content safety using an LLM.</p></td><td><p><code>examples/configs/nemoguards</code></p><p><code>examples/configs/content_safety</code></p><p><code>examples/configs/nemoguards_cache</code></p><p><code>examples/configs/content_safety_multilingual</code></p><p><code>examples/configs/content_safety_local</code></p><p><code>examples/configs/content_safety_api_keys</code></p><p><code>examples/configs/gs_content_safety/config</code></p><p><code>examples/configs/content_safety_reasoning</code></p></td></tr>
<tr><td><p><code>alignscore check facts</code></p></td><td><p><code>nemoguardrails/library/factchecking/align_score</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check facts using AlignScore.</p></td><td><p><code>examples/configs/rag/fact_checking</code></p></td></tr>
<tr><td><p><code>gliner detect pii on output</code></p></td><td><p><code>nemoguardrails/library/gliner</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Check if the bot output has PII using GLiNER.</p></td><td><p><code>examples/configs/gliner/pii_detection</code></p></td></tr>
<tr><td><p><code>gliner mask pii on output</code></p></td><td><p><code>nemoguardrails/library/gliner</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Mask any detected PII in the bot output using GLiNER.</p></td><td><p><code>examples/configs/gliner/pii_masking</code></p></td></tr>
<tr><td><p><code>guardrailsai check output</code></p></td><td><p><code>nemoguardrails/library/guardrails_ai</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check output text using relevant Guardrails AI validators.</p></td><td><p><code>examples/configs/guardrails_ai</code></p></td></tr>
<tr><td><p><code>hallucination warning</code></p></td><td><p><code>nemoguardrails/library/hallucination</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Warning rail for hallucination.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>self check hallucination</code></p></td><td><p><code>nemoguardrails/library/hallucination</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Output rail for checking hallucinations using the LLM.</p></td><td><p><code>examples/configs/rag/custom_rag_output_rails</code></p></td></tr>
<tr><td><p><code>injection detection</code></p></td><td><p><code>nemoguardrails/library/injection_detection</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Detect injection attacks.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>llama guard check output</code></p></td><td><p><code>nemoguardrails/library/llama_guard</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Check output using Llama Guard.</p></td><td><p><code>examples/configs/llama_guard</code></p></td></tr>
<tr><td><p><code>regex check output</code></p></td><td><p><code>nemoguardrails/library/regex</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check if the bot output matches any forbidden regex patterns.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>self check facts</code></p></td><td><p><code>nemoguardrails/library/self_check/facts</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Use the LLM to fact-check output.</p></td><td><p><code>examples/configs/rag/custom_rag_output_rails</code></p><p><code>examples/configs/llm/hf_pipeline_llama2</code></p></td></tr>
<tr><td><p><code>self check output</code></p></td><td><p><code>nemoguardrails/library/self_check/output_check</code></p></td><td><p>✔</p></td><td><p>✗</p></td><td><p>Use the LLM to check if output should be allowed.</p></td><td><p><code>examples/configs/self_check_thinking</code></p><p><code>examples/configs/llm/vertexai</code></p></td></tr>
<tr><td><p><code>detect sensitive data on output</code></p></td><td><p><code>nemoguardrails/library/sensitive_data_detection</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check if the bot output has any sensitive data using Presidio.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>mask sensitive data on output</code></p></td><td><p><code>nemoguardrails/library/sensitive_data_detection</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Mask any sensitive data found in the bot output using Presidio.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>hf classifier check output $classifier=&lt;name&gt;</code></p></td><td><p><code>nemoguardrails/library/hf_classifier</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Check output using a named HuggingFace classifier. When streaming, the check runs on the accumulated response after stream completion. Requires an external server when using <code>vllm</code>, <code>kserve</code>, or <code>fms</code> engines.</p></td><td><p>N/A</p></td></tr>
</tbody>
</table>

## Retrieval Rails {#_retrieval_rails .section}

Retrieval rails are flows that validate content retrieved from knowledge bases before it is used in LLM prompts. Configure these flows in `rails.retrieval.flows` in your `config.yml` file.

**Retrieval rails**

<table>
<thead>
<tr><th>Flow Name</th><th>Library</th><th>Requires a Configured LLM</th><th>Requires External Server Calls</th><th>Description</th><th>Example Configs</th></tr>
</thead>
<tbody>
<tr><td><p><code>gliner detect pii on retrieval</code></p></td><td><p><code>nemoguardrails/library/gliner</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Check if the relevant chunks from the knowledge base have any PII using GLiNER.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>gliner mask pii on retrieval</code></p></td><td><p><code>nemoguardrails/library/gliner</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Mask any detected PII in the relevant chunks from the knowledge base using GLiNER.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>regex check retrieval</code></p></td><td><p><code>nemoguardrails/library/regex</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check if retrieved content matches any forbidden regex patterns.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>detect sensitive data on retrieval</code></p></td><td><p><code>nemoguardrails/library/sensitive_data_detection</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Check if the relevant chunks from the knowledge base have any sensitive data using Presidio.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>mask sensitive data on retrieval</code></p></td><td><p><code>nemoguardrails/library/sensitive_data_detection</code></p></td><td><p>✗</p></td><td><p>✗</p></td><td><p>Mask any sensitive data found in the relevant chunks from the knowledge base using Presidio.</p></td><td><p>N/A</p></td></tr>
<tr><td><p><code>hf classifier check retrieval $classifier=&lt;name&gt;</code></p></td><td><p><code>nemoguardrails/library/hf_classifier</code></p></td><td><p>✗</p></td><td><p>✔</p></td><td><p>Check retrieved content using a named HuggingFace classifier. If blocked, all retrieved chunks are cleared. Requires an external server when using <code>vllm</code>, <code>kserve</code>, or <code>fms</code> engines.</p></td><td><p>N/A</p></td></tr>
</tbody>
</table>

## Statistics {#_statistics .section}

The NeMo Guardrails library provides 32 total flows:

-   13 self-contained flows that require no external dependencies or LLM.
-   9 flows that require external service dependencies. This count includes 3 `hf_classifier` flows that require an external server when using `vllm`, `kserve`, or `fms` engines.
-   10 flows that use an LLM from `config.models`.

Breakdown by rail type:

-   11 input rails.
-   15 output rails.
-   6 retrieval rails.

## Additional resources

-   [NeMo Guardrails Configuration Overview](https://docs.nvidia.com/nemo/guardrails/latest/configure-rails/overview.html)
-   [NeMo Guardrails repository](https://github.com/NVIDIA/NeMo-Guardrails)
