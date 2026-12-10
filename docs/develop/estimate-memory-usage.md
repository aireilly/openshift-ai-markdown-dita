---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Estimate memory usage {#estimate-memory-usage}

To learn how to estimate the amount of memory you need for running and training a specific model, as well as whether your configured GPUs can support the model, use the memory estimator. The memory estimator currently supports only Supervised Fine-tuning \(SFT\) and Orthogonal Subspace Fine-tuning \(OSFT\) algorithms. See the following example files in the Training Hub Git repository:

-   For the Memory Estimator API, see the `src/training_hub/profiling/memory_estimator.py` file.
-   For an example notebook that uses the API, see `notebooks/memory_estimator_example.ipynb` file.

## Additional resources

-   [Training Hub Git repository](https://github.com/Red-Hat-AI-Innovation-Team/training_hub/tree/main/src/training_hub/)
