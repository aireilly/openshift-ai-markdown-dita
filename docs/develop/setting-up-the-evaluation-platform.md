---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Evaluation platform setup steps and requirements {#evaluation-platform-setup-steps-and-requirements}

Deploy the evaluation platform and install the tools required to run model evaluations, so you can benchmark LLMs, assess quality, and test safety before production deployment.

EvalHub is a centralized evaluation orchestration service that runs on your OpenShift AI cluster, providing a REST API for submitting evaluation jobs against your model endpoints. With EvalHub deployed, your teams can benchmark models against standardized tasks, track results, and share the evaluation infrastructure across namespaces using built-in multi-tenancy.

Setting up the evaluation platform involves two steps that prepare your cluster for evaluation workflows:

Deploy the evaluation service
:   Deploy EvalHub through the TrustyAI Operator to provide the evaluation API on your cluster. EvalHub orchestrates evaluation jobs, manages benchmark providers, and stores results in PostgreSQL.

Install client tools
:   Install the EvalHub Python SDK and CLI to interact with the evaluation service from your workbench or local environment. The SDK provides programmatic access for submitting evaluation jobs, while the CLI provides terminal-based workflows.
