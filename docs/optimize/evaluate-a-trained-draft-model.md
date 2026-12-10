---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Evaluate a trained draft model {#evaluate-a-trained-draft-model}

Assess a trained draft model by acceptance rate, latency, and throughput, and compare it with a verifier-only baseline before you conclude that inference is faster.

## What evaluation measures {.section}

Evaluating a draft model means measuring how often the verifier accepts its proposed tokens and how the pair performs on requests that are representative of your workload. The main measurements are acceptance rate, latency, and throughput.

## Acceptance rate {.section}

Acceptance rate is how often the verifier accepts the draft model's proposed tokens. A higher acceptance rate can allow more tokens to be generated for each verifier pass.

## Latency {.section}

Latency is how long requests take and how quickly output tokens arrive.

## Throughput {.section}

Throughput is how many tokens the system produces per second under the tested load.

## Compare against a verifier-only baseline {.section}

High acceptance alone does not guarantee faster inference, because the draft model also uses compute and memory. To establish a speedup, compare against a separate verifier-only benchmark that uses the same hardware, dataset, and request settings.

!!! important
    Training loss helps select a checkpoint, but it does not establish how fast that checkpoint runs during inference.

## Evaluation examples {.section}

The AI Examples evaluation guide provides an example workflow that saves its results in the configured output directory on the shared PVC. In that example, `acceptance.csv` contains acceptance metrics, `perf_results.csv` contains performance measurements, and the `artifacts/` directory contains detailed benchmark outputs.

!!! note
    The AI Examples evaluation workflow is an example and is not an officially supported procedure. It runs with speculative decoding enabled and does not automatically run a verifier-only comparison.

For the benchmark workflow and the available performance metrics, see the Speculators performance evaluation documentation.

<related-links>
&#10;    <link href="serve-a-verifier-model-with-a-trained-draft-model.md" format="markdown">&#10;      <linktext>Serve a verifier model with a trained draft model</linktext>&#10;    </link>&#10;    <link href="verify-trained-draft-model-checkpoints.md" format="markdown">&#10;      <linktext>Verify trained draft model checkpoints</linktext>&#10;    </link>&#10;    <link href="train-a-draft-model-from-saved-hidden-states.md" format="markdown">&#10;      <linktext>Train a draft model from saved hidden states</linktext>&#10;    </link>&#10;    <link href="extract-hidden-states-and-train-in-one-offline-job.dita">&#10;      <linktext>Extract hidden states and train in one offline job</linktext>&#10;    </link>&#10;    <link href="train-a-draft-model-with-on-demand-hidden-states.dita">&#10;      <linktext>Train a draft model with on-demand hidden states</linktext>&#10;    </link>&#10;    <link keyref="speculators-performance">&#10;      <linktext>Evaluating model performance in the Speculators documentation</linktext>&#10;    </link>&#10;    <link keyref="ai-examples-evaluation">&#10;      <linktext>AI Examples evaluation guide</linktext>&#10;    </link>&#10;  
</related-links>
