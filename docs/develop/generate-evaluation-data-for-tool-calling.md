---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Generate evaluation data for tool calling {#generate-evaluation-data-for-tool-calling}

You can automatically generate tool-calling evaluation benchmark data from your custom Model Context Protocol \(MCP\) servers and evaluate models against those benchmarks.

The evaluation pipeline produces verified question-answer-tool-call triplets with quality scoring. With this, you can rank models by their tool-calling accuracy on your tool ecosystem before deploying to production.

This capability extends the MCP Server Distillation workflow for training data generation. After you fine-tune a model on MCP distillation data, you use this evaluation pipeline to validate the model’s performance with verified benchmarks.
