---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Select a training dataset and responses {#select-a-training-dataset}

Choose a built-in or custom dataset for draft model training and decide whether the verifier model regenerates assistant responses before extraction in Red Hat OpenShift AI.

## Built-in datasets {.section}

Set `dataset_name` to one of the built-in datasets. The SDK supports three names.

**Built-in dataset names**

| Value | Content and example use |
|---|---|
| `ultrachat` | Conversational data. The `DATA_ONLY` example uses this dataset. |
| `magpie` | The `OFFLINE` and `ONLINE` examples use this dataset. |
| `gsm8k` | Question and answer data for arithmetic reasoning. |

## Custom datasets {.section}

Set `dataset_name` to a PVC URI that points to a JSON or JSONL file containing conversations in a format supported by Speculators. The form is `pvc://claim/file.json` or `pvc://claim/file.jsonl`.

This SDK integration does not accept other dataset IDs or direct local paths. The [Speculators data-preparation command line interface][speculators-prepare-data] supports broader input options, but use the dataset choices in this topic for the notebook workflow.

A custom dataset must be on the same claim as the output directory.

## Response regeneration {.section}

`regenerate_responses` controls which assistant responses are used. `dataset_name` applies to every extraction run, whether or not you regenerate responses.

**Effect of regenerate\_responses**

| Value | Effect |
|---|---|
| `False` | Uses the dataset's existing assistant responses. Use this setting for custom datasets, and to skip response generation on a first run. |
| `True` | Asks the verifier model through vLLM to generate new responses to the dataset prompts, then preprocesses those prompt-response pairs and extracts hidden states. This adds a generation step and saves `regenerated_responses.jsonl`. Supported only for `magpie`, `ultrachat`, and `gsm8k`. |

The notebooks set `regenerate_responses=True`. Change it to `False` to use existing responses. Custom datasets require `False`.

For details on generating responses before preprocessing, see the [Speculators response regeneration guide][speculators-response-regeneration].

## Workload guidance for a first run {.section}

For a first run, keep `max_samples=500` and `total_seq_len=2048` to limit the workload. More samples or longer sequences require more hidden-state storage.

Check the free capacity of the shared PVC before you increase the sample count or the sequence length. The processed dataset, hidden states, and checkpoints all consume the same claim.

## Modes that use these settings {.section}

Dataset selection and response regeneration apply to `DATA_ONLY`, `OFFLINE`, and `ONLINE`. They do not apply to `TRAIN_ONLY`, which reads a dataset that an earlier job already prepared.

<related-links>
&#10;    <link href="extract-hidden-states-with-a-managed-vllm-sidecar.md" format="markdown">&#10;      <linktext>Extract hidden states with a managed vLLM sidecar</linktext>&#10;    </link>&#10;    <link href="extract-hidden-states-and-train-in-one-offline-job.dita">&#10;      <linktext>Extract hidden states and train in one offline job</linktext>&#10;    </link>&#10;    <link href="train-a-draft-model-with-on-demand-hidden-states.dita">&#10;      <linktext>Train a draft model with on-demand hidden states</linktext>&#10;    </link>&#10;    <link keyref="speculators-response-regeneration">&#10;      <linktext>Speculators response regeneration guide</linktext>&#10;    </link>&#10;  
</related-links>
