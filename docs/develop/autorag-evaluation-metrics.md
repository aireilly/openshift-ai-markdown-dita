---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# AutoRAG evaluation metrics {#autorag-evaluation-metrics}

Choose an optimization metric that reflects the quality you want to improve. AutoRAG ranks patterns by that metric and displays additional evaluation results for comparison.

The available optimization metrics depend on the run preset. **Overall score** is the default for both presets. Unitxt and RAGAS identify different evaluators; compare scores from the same evaluator and metric when assessing patterns.

<table>
<thead>
<tr><th>Metric</th><th>Use</th><th>Available presets</th></tr>
</thead>
<tbody>
<tr><td><p>Overall score</p></td><td><p>A combined assessment of the evaluated quality measures. Use it for an initial comparison, then inspect the individual metrics and sample answers.</p></td><td><p>Faster; Better quality</p></td></tr>
<tr><td><p>Faithfulness (Unitxt)</p></td><td><p>How well an answer is supported by the retrieved context. Use it when answers must remain grounded in the source content.</p></td><td><p>Faster; Better quality</p></td></tr>
<tr><td><p>Answer correctness (Unitxt)</p></td><td><p>How well an answer matches the expected answers in the evaluation data.</p></td><td><p>Faster; Better quality</p></td></tr>
<tr><td><p>Faithfulness (RAGAS)</p></td><td><p>How well an answer is supported by the retrieved context, evaluated with RAGAS.</p></td><td><p>Better quality</p></td></tr>
<tr><td><p>Answer relevancy (RAGAS)</p></td><td><p>How directly an answer addresses the question.</p></td><td><p>Better quality</p></td></tr>
<tr><td><p>Context precision (RAGAS)</p></td><td><p>How relevant the retrieved context is to the question.</p></td><td><p>Better quality</p></td></tr>
<tr><td><p>Context recall (RAGAS)</p></td><td><p>How much of the relevant information is present in the retrieved context.</p></td><td><p>Better quality</p></td></tr>
</tbody>
</table>

Higher scores indicate better performance for these measures. When scores are close, compare the available confidence intervals and inspect individual questions in **Sample Q&amp;A**.

A faithful answer can still be incomplete or incorrect for the user’s question. Use both faithfulness and correctness scores when selecting a pattern, then test additional questions that represent your use case.

## Additional resources

-   [Create an AutoRAG optimization run](creating-autorag-optimization-run.md)
-   [Evaluate AutoRAG results](evaluating-autorag-results.md)
