---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Install the TrustyAI service for a project {#installing-trustyai-service}

Install the TrustyAI service on a project to provide access to its features for all models deployed within that project. An instance of the TrustyAI service is required for each project, or namespace, that contains models that the data scientists want to monitor.

!!! note
    Install only one instance of the TrustyAI service in a project. Multiple instances in the same project can result in unexpected behavior.

    TrustyAI only supports models deployed with OpenVINO Model Server \(OVMS\). Non-OVMS models are not supported. Installing TrustyAI into a namespace where non-OVMS models are deployed can cause errors in the TrustyAI service.
