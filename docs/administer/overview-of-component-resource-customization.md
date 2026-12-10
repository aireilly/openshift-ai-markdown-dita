---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Component deployment resource customization {#overview-of-component-resource-customization}

You can customize deployment resources that are related to the Red Hat OpenShift AI Operator, for example, CPU and memory limits and requests. For resource customizations to persist without being overwritten by the Operator, the `opendatahub.io/managed: true` annotation must not be present in the YAML file for the component deployment. This annotation is absent by default.

The following table shows the deployment names for each component in the `redhat-ods-applications` namespace.

!!! important
    Components denoted with `(Technology Preview)` in this table are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using Technology Preview features in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process. For more information about the support scope of Red Hat Technology Preview features, see *Technology Preview Features Support Scope*.

<table>
<thead>
<tr><th>Component</th><th>Deployment names</th></tr>
</thead>
<tbody>
<tr><td><p>KServe</p></td><td><ul><li><p>kserve-controller-manager</p></li><li><p>odh-model-controller</p></li></ul></td></tr>
<tr><td><p>Ray</p></td><td><p>kuberay-operator</p></td></tr>
<tr><td><p>Kueue</p></td><td><p>kueue-controller-manager</p></td></tr>
<tr><td><p>Workbenches</p></td><td><ul><li><p>notebook-controller-deployment</p></li><li><p>odh-notebook-controller-manager</p></li></ul></td></tr>
<tr><td><p>Dashboard</p></td><td><p>rhods-dashboard</p></td></tr>
<tr><td><p>Model serving</p></td><td><ul><li><p>modelmesh-controller</p></li><li><p>odh-model-controller</p></li></ul></td></tr>
<tr><td><p>Model registry</p></td><td><p>model-registry-operator-controller-manager</p></td></tr>
<tr><td><p>AI pipelines</p></td><td><p>data-science-pipelines-operator-controller-manager</p></td></tr>
<tr><td><p>Training Operator</p></td><td><p>kubeflow-training-operator</p></td></tr>
</tbody>
</table>

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
