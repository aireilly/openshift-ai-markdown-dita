---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Speculative decoding and draft models {#speculative-decoding-and-draft-models}

Speculative decoding uses a small draft model to propose tokens that a larger verifier model checks in one pass. Training a custom draft model can reduce generation latency when a pretrained draft matches your workload poorly.

## Why token-at-a-time generation is slow {.section}

Large language models generate a response one token at a time. A token is a word or part of a word. Each new token requires another pass through the model, and each pass reads the model weights from GPU memory. For large models, repeatedly reading those weights can limit generation speed, particularly when the system processes only a few requests at a time.

## The draft and verify loop {.section}

Speculative decoding adds a smaller, faster draft model in front of the verifier model. The verifier model is the model whose output you want. For each step, the draft model proposes several tokens ahead. The verifier model then checks all of those proposals together in a single forward pass.

The verifier keeps the proposals it accepts. If it rejects a token, it supplies a replacement and discards the remaining proposals. Drafting then continues from the updated response. When several proposals are accepted, the response advances by multiple tokens for each verifier pass.

With the appropriate verification procedure, the loop preserves the verifier model's output distribution.

!!! note
    The verifier model's weights remain unchanged during draft model training. Training changes only the draft model.

## What determines the speedup {.section}

Performance gains depend on three factors: how closely the draft model matches the verifier model's predictions, the cost of running the draft model, and the workload.

Measure acceptance rate, latency, and throughput against a verifier-only baseline before you conclude that a draft model makes inference faster. For details, see Evaluate a trained draft model.

## When to train a custom draft model {.section}

Use a compatible pretrained draft model when one is available and performs well on your workload.

Train a custom draft model when a pretrained draft model is unavailable or when its proposals match your verifier's predictions poorly. Training aligns the draft model with both your verifier model and the distribution of your traffic.

For the supported architectures and the scope limits that apply to training, see the supported configurations topic linked from this topic.

## What the Kubeflow SDK adds {.section}

Training a custom draft model requires more than a training loop. It requires preparing data, running the verifier model through vLLM, collecting hidden states, and making those inputs available to the draft-model trainer. Without an integration, you must connect these steps with scripts and configure execution, shared storage, and GPU resources yourself.

The Kubeflow SDK brings these tasks into a configurable Python interface. You specify the verifier model, dataset, training settings, storage paths, and resource requirements. The SDK prepares the execution scripts and workload configuration, and Kubeflow Trainer runs the jobs with the selected runtime. For managed modes, the SDK also configures the vLLM sidecar and waits for it to become ready.

Because the interface separates extraction from training, you can reuse prepared inputs across training experiments or combine the stages when that better fits your workflow. The SDK also runs the jobs on shared storage, so a workbench can inspect the files that a job wrote.

<related-links>
&#10;    <link href="evaluate-a-trained-draft-model.md" format="markdown">&#10;      <linktext>Evaluate a trained draft model</linktext>&#10;    </link>&#10;    <link href="choose-a-draft-model-training-path.md" format="markdown">&#10;      <linktext>Choose a draft model training path</linktext>&#10;    </link>&#10;    <link href="draft-model-training-modes.md" format="markdown">&#10;      <linktext>Draft model training modes and resume behavior</linktext>&#10;    </link>&#10;    <link href="draft-model-training-supported-configurations.md" format="markdown">&#10;      <linktext>Supported configurations and limitations for draft model training</linktext>&#10;    </link>&#10;    <link keyref="speculators-getting-started">&#10;      <linktext>Speculators getting started guide</linktext>&#10;    </link>&#10;  
</related-links>
