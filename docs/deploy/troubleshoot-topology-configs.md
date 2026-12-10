---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot topology configuration {#troubleshoot-topology-configs}

Use the following information to troubleshoot topology configuration issues.

Configuration does not appear in the wizard topology selector
:   Verify that the `opendatahub.io/config-type` label is set correctly for the topology type. Check that you are looking in the correct topology section. For example, a configuration with `workload-multi-node-data-parallel` should enable the **Multi-node data-parallel** option, not other topology options.

YAML editor displays validation errors when saving
:   Review the error message for specific field violations. Common issues include forbidden `baseRefs` fields, missing scheduler replicas for P/D topologies, or invalid resource specifications.

Cannot find the llm-d topology configurations page in Settings
:   Ensure you are logged in with administrator privileges. The **llm-d topology configurations** page is only visible to users with cluster administrator or OpenShift AI administrator roles. If you have administrator access but the page does not appear, verify that the model serving platform is installed and enabled.

## Additional resources

-   [LLM deployment topology patterns](llm-deployment-topology-patterns.md)
-   [Managing topology configuration templates](managing-topology-configs.md)
-   [Managing existing topology configuration](managing-existing-topology-configs.md)
