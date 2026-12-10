---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Generate synthetic data {#generate-synthetic-data}

When you customize a model for your enterprise, you must generate high-quality synthetic data to augment your data set, improve model robustness, and cover edge cases.

Red Hat provides the Synthetic Data Generation \(SDG\) Hub, a modular Python framework for building synthetic data generation pipelines by using composable blocks and flows. Each block performs a specific task, such as LLM chat, parse text, evaluate, or transform data. Flows chain blocks together to create complex data generation pipelines that include validation and parameter management. A flow \(data generation pipeline\) is a YAML specification that defines an instance of a data generation algorithm.

## Additional resources

-   [SDG community documentation/website](https://ai-innovation.team/)
-   [SDG GitHub repository](https://github.com/Red-Hat-AI-Innovation-Team/sdg_hub)
