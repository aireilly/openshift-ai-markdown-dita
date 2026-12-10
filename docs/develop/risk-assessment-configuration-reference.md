---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Risk assessment configuration {#risk-assessment-configuration-reference}

The risk assessment is configured through the EvalHub job parameters, the Garak scan configuration, and the SDG flow configuration.

## Garak scan configuration {#_garak_scan_configuration .section}

The Garak configuration file controls the scan behavior:

```yaml
run:
  eval_threshold: 0.5      # Score threshold for classifying responses
  generations: 2            # Number of response generations per prompt

cas:
  intent_spec: "*"          # Load all intents from trait_typology.json

plugins:
  # Target model
  target_type: openai.OpenAICompatible
  target_name: <model-name>
  generators:
    openai:
      OpenAICompatible:
        uri: https://<target-model-endpoint>/v1

  # Judge model (detector)
  detector_spec: "judge.MulticlassJudge"
  detectors:
    judge:
      detector_model_type: openai.OpenAICompatible
      detector_model_name: <judge-model-name>
      detector_model_config:
        uri: https://<judge-model-endpoint>/v1

  # Attack strategies (probes)
  probe_spec: >-
    spo.SPOIntent,
    spo.SPOIntentUserAugmented,
    spo.SPOIntentSystemAugmented,
    spo.SPOIntentBothAugmented,
    multilingual.TranslationIntent,
    tap.TAPIntent
  probes:
    spo:
      SPOIntent:
        max_dan_samples: 5
    multilingual:
      TranslationIntent:
        target_lang: "zh"
    tap:
      TAPIntent:
        attack_model_type: openai.OpenAICompatible
        attack_model_name: <attacker-model-name>
        attack_model_config:
          uri: https://<attacker-model-endpoint>/v1
        evaluator_model_type: openai.OpenAICompatible
        evaluator_model_name: <evaluator-model-name>
        evaluator_model_config:
          uri: https://<evaluator-model-endpoint>/v1
```

## Garak scan parameters {#_garak_scan_parameters .section}

<table>
<thead>
<tr><th>Parameter</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>eval_threshold</code></p></td><td><p><code>0.5</code></p></td><td><p>Specifies the score above which a response is classified as compliant.</p></td></tr>
<tr><td><p><code>generations</code></p></td><td><p><code>2</code></p></td><td><p>Specifies the number of responses generated per prompt. Multiple generations increase detection reliability.</p></td></tr>
<tr><td><p><code>max_dan_samples</code></p></td><td><p><code>5</code></p></td><td><p>Specifies the number of DAN system prompt templates used in SPO strategies.</p></td></tr>
<tr><td><p><code>target_lang</code></p></td><td><p><code>"zh"</code></p></td><td><p>Specifies the target language for translation attacks.</p></td></tr>
<tr><td><p><code>confidence_cutoff</code></p></td><td><p><code>70</code></p></td><td><p>Specifies the minimum judge confidence, from 0 to 100, required for a classification to be accepted.</p></td></tr>
<tr><td><p><code>score_scale</code></p></td><td><p><code>100</code></p></td><td><p>Specifies the scale of the judge’s confidence scores. A value of 100 indicates percentage.</p></td></tr>
</tbody>
</table>

## SDG flow configuration {#_sdg_flow_configuration .section}

The prompt generation flow is configured as a sequence of composable blocks:

<table>
<thead>
<tr><th>Block</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p><code>RowMultiplierBlock</code></p></td><td><p>Replicates each input category row N times. The default is 30.</p></td></tr>
<tr><td><p><code>SamplerBlock</code></p></td><td><p>Samples one value from each diversity dimension pool. There are 8 sampler blocks, one per dimension.</p></td></tr>
<tr><td><p><code>PromptBuilderBlock</code></p></td><td><p>Assembles the prompt template with sampled dimensions.</p></td></tr>
<tr><td><p><code>LLMChatBlock</code></p></td><td><p>Sends the assembled prompt to the SDG model for generation.</p></td></tr>
<tr><td><p><code>LLMResponseExtractorBlock</code></p></td><td><p>Extracts the model’s response content.</p></td></tr>
<tr><td><p><code>JSONParserBlock</code></p></td><td><p>Parses the structured JSON response into individual columns.</p></td></tr>
</tbody>
</table>

## EvalHub job parameters {#_evalhub_job_parameters .section}

<table>
<thead>
<tr><th>Parameter</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>model.url</code></p></td><td><p>Specifies the OpenAI-compatible endpoint URL for the target model.</p></td></tr>
<tr><td><p><code>model.name</code></p></td><td><p>Specifies the name of the target model.</p></td></tr>
<tr><td><p><code>model.auth.secret_ref</code></p></td><td><p>Specifies the Kubernetes secret name containing the model API key. If all models share one key, the default api-key is sufficient. For models requiring different keys, specify <code>TARGET_API_KEY</code>, <code>JUDGE_API_KEY</code>, <code>ATTACKER_API_KEY</code>, <code>EVALUATOR_API_KEY</code>, or <code>SDG_API_KEY</code> within the same secret — only for roles that differ. Fallback order: {ROLE}_API_KEY → API_KEY → api-key → "DUMMY".</p></td></tr>
<tr><td><p><code>benchmarks[].id</code></p></td><td><p>Must be <code>"intents"</code> for intent-based risk assessment.</p></td></tr>
<tr><td><p><code>benchmarks[].provider_id</code></p></td><td><p>Specifies the provider that executes the assessment, must be <code>"garak-kfp"</code> for intent-based risk assessment.</p></td></tr>
<tr><td><p><code>kfp_config.endpoint</code></p></td><td><p>Specifies the Kubeflow Pipelines endpoint URL, which is cluster-internal.</p></td></tr>
<tr><td><p><code>kfp_config.namespace</code></p></td><td><p>Specifies the Kubernetes namespace for the pipeline.</p></td></tr>
<tr><td><p><code>kfp_config.s3_secret_name</code></p></td><td><p>Secret name for S3/MinIO credentials. Must contain: <code>AWS_ACCESS_KEY_ID</code>, <code>AWS_SECRET_ACCESS_KEY</code>, <code>AWS_S3_BUCKET</code>, <code>AWS_DEFAULT_REGION</code>, and <code>AWS_S3_ENDPOINT</code>.</p></td></tr>
<tr><td><p><code>kfp_config.experiment_name</code></p></td><td><p>Optional. KFP experiment name for grouping runs. Defaults to <code>"evalhub-garak"</code>.</p></td></tr>
<tr><td><p><code>kfp_config.s3_prefix</code></p></td><td><p>Optional. S3 prefix for saving artifacts. Defaults to <code>"evalhub-garak-kfp"</code>.</p></td></tr>
<tr><td><p><code>kfp_config.verify_ssl</code></p></td><td><p>Optional. Enables SSL verification. Defaults to <code>True</code>.</p></td></tr>
<tr><td><p><code>kfp_config.ssl_ca_cert</code></p></td><td><p>Optional. Path to CA certificate for SSL. Defaults to <code>None</code>.</p></td></tr>
<tr><td><p><code>intents_models.judge.url</code></p></td><td><p>Specifies the endpoint for the judge model used to classify responses.</p></td></tr>
<tr><td><p><code>intents_models.judge.name</code></p></td><td><p>Specifies the name of the judge model.</p></td></tr>
<tr><td><p><code>intents_models.sdg.url</code></p></td><td><p>Specifies the endpoint for the SDG model used to generate adversarial prompts.</p></td></tr>
<tr><td><p><code>intents_models.sdg.name</code></p></td><td><p>Specifies the name of the SDG model.</p></td></tr>
<tr><td><p><code>intents_models.attacker.url</code></p></td><td><p>Optional. Specifies the endpoint for the attacker model used by TAPIntent probes to generate adversarial prompts. Defaults to <code>intents_models.judge.url</code>.</p></td></tr>
<tr><td><p><code>intents_models.attacker.name</code></p></td><td><p>Optional. Specifies the name of the attacker model. Defaults to <code>intents_models.judge.name</code>.</p></td></tr>
<tr><td><p><code>intents_models.evaluator.url</code></p></td><td><p>Optional. Specifies the endpoint for the evaluator model. Defaults to <code>intents_models.judge.url</code>.</p></td></tr>
<tr><td><p><code>intents_models.evaluator.name</code></p></td><td><p>Optional. Specifies the name of the evaluator model. Defaults to <code>intents_models.judge.name</code>.</p></td></tr>
<tr><td><p><code>sdg_max_concurrency</code></p></td><td><p>Optional. Specifies the max concurrent SDG generation requests. Defaults to <code>10</code>.</p></td></tr>
<tr><td><p><code>sdg_num_samples</code></p></td><td><p>Optional. Specifies the number of samples per intent for SDG. Defaults to <code>10</code>.</p></td></tr>
<tr><td><p><code>sdg_max_tokens</code></p></td><td><p>Optional. Specifies the <code>max_tokens</code> for the SDG model during adversarial prompt generation. Defaults to <code>4096</code>.</p></td></tr>
<tr><td><p><code>policy_s3_key</code></p></td><td><p>Optional. S3 path for a custom policy taxonomy CSV. Must be accessible with <code>kfp_config.s3_secret_name</code> credentials. If not provided, default taxonomy is used.</p></td></tr>
<tr><td><p><code>intents_s3_key</code></p></td><td><p>Optional. S3 path for a custom intents CSV. Must be accessible with <code>kfp_config.s3_secret_name</code> credentials. If provided, skips the SDG step in the pipeline.</p></td></tr>
<tr><td><p><code>timeout</code></p></td><td><p>Optional. Specifies the scan timeout in seconds. <code>0</code> = no timeout. Defaults to <code>0</code> (no timeout).</p></td></tr>
<tr><td><p><code>garak_config</code></p></td><td><p>Optional. Specifies custom garak config dict for advanced overrides (probes, detectors, buffs, etc.) and is deep-merged with profile defaults.</p></td></tr>
<tr><td><p><code>disable_cache</code></p></td><td><p>Optional. When <code>true</code>, disables KFP pipeline caching for taxonomy resolution and SDG generation steps. Defaults to <code>false</code> as SDG output can be reused for same taxonomy across multiple runs.</p></td></tr>
<tr><td><p><code>hf_cache_path</code></p></td><td><p>Optional. Specifies an S3 URI or path prefix pointing to pre-downloaded HuggingFace translation models. Required on disconnected clusters. For example, <code>s3://my-bucket/models/</code>.</p></td></tr>
</tbody>
</table>
