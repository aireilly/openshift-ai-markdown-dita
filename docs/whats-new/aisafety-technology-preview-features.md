---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AI Safety {#GUID-3e0f1f4a-0612-4267-9652-5ded0c947fbd}

AI Safety includes the following technology preview features for OpenShift AI 3.6.

Benchmark collections in the Evaluations Dashboard
:   OpenShift AI dashboard now provides groups of benchmarks with tested metrics, thresholds, and weights that you can run against a model. These collections mean that you can choose from a group of benchmark pre-filtered to your needs, instead of choosing from several hundred options. You can create your own collections, set *per-benchmark* thresholds and relative weights, and supply your own test data from S3-compatible object storage. *Benchmark collections*lists the collections in your project. *Runs* lists evaluation runs and their results.

    This release supports evaluating models. Evaluating other asset types is not yet available.
