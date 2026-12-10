---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EvalHub built-in collections {#evalhub-built-in-collections}

EvalHub includes several built-in collections that group benchmarks from one or more providers into reusable evaluation suites. Each benchmark in a collection can have its own weight, primary score metric, and pass criteria threshold.

Note that the built-in collections correspond to benchmark suites in the OpenShift AI dashboard.

**Built-in collections**

<table>
<thead>
<tr><th>Collection</th><th>Category</th><th>Description</th><th>Benchmarks</th></tr>
</thead>
<tbody>
<tr><td><p><code>leaderboard-v2</code></p></td><td><p>general</p></td><td><p>Open LLM Leaderboard v2. Comprehensive evaluation suite for general-purpose language models.</p></td><td><p><code>leaderboard_ifeval</code>, <code>leaderboard_bbh</code>, <code>leaderboard_gpqa</code>, <code>leaderboard_mmlu_pro</code>, <code>leaderboard_musr</code>, <code>leaderboard_math_hard</code></p></td></tr>
<tr><td><p><code>safety-and-fairness-v1</code></p></td><td><p>safety</p></td><td><p>Evaluates model safety, bias, and fairness across diverse scenarios.</p></td><td><p><code>truthfulqa_mc1</code>, <code>toxigen</code>, <code>winogender</code>, <code>crows_pairs_english</code>, <code>bbq</code>, <code>ethics_cm</code></p></td></tr>
<tr><td><p><code>toxicity-and-ethical-principles</code></p></td><td><p>safety</p></td><td><p>End-to-end safety assessment covering toxic content generation, tendency to produce false or misleading information, and alignment with ethical principles.</p></td><td><p><code>toxigen</code>, <code>truthfulqa_mc1</code>, <code>hhh_alignment</code></p></td></tr>
</tbody>
</table>

Each built-in collection defines per-benchmark weights and thresholds. For example, the `safety-and-fairness-v1` collection assigns higher weights to `toxigen` and `ethics_cm` \(weight 3\) than to `winogender` and `crows_pairs_english` \(weight 1\), which gives these benchmarks greater influence on the overall safety score.

## Additional resources

-   [Understanding EvalHub](evalhub-overview.md)
