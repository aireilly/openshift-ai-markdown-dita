---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EvalHub roles {#evalhub-roles-reference}

EvalHub uses virtual Kubernetes resources for tenant authorization. These resources do not correspond to actual Kubernetes API resources. EvalHub performs SubjectAccessReview \(SAR\) checks against these resources in the tenant namespace specified by the `X-Tenant` header.

To authorize tenant users, create a Role in the tenant namespace granting the required verbs on these virtual resources. For instructions, see [../develop/evalhub-grant-access-to-evalhub.md\#](../develop/evalhub-grant-access-to-evalhub.md).

**Virtual resources for tenant authorization**

<table>
<thead>
<tr><th>API group</th><th>Resource</th><th>Verbs</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>trustyai.opendatahub.io</code></p></td><td><p><code>evaluations</code></p></td><td><p><code>get</code>, <code>list</code>, <code>create</code>, <code>update</code>, <code>delete</code></p></td><td><p>Submit, view, update, and delete evaluation jobs.</p></td></tr>
<tr><td><p><code>trustyai.opendatahub.io</code></p></td><td><p><code>collections</code></p></td><td><p><code>get</code>, <code>list</code>, <code>create</code>, <code>update</code>, <code>delete</code></p></td><td><p>Create, view, update, and delete benchmark collections.</p></td></tr>
<tr><td><p><code>trustyai.opendatahub.io</code></p></td><td><p><code>providers</code></p></td><td><p><code>get</code>, <code>list</code>, <code>create</code>, <code>update</code>, <code>delete</code></p></td><td><p>Create, view, update, and delete evaluation providers.</p></td></tr>
<tr><td><p><code>trustyai.opendatahub.io</code></p></td><td><p><code>status-events</code></p></td><td><p><code>create</code></p></td><td><p>Report job progress. Used by operator-provisioned job ServiceAccounts, not by tenant users.</p></td></tr>
<tr><td><p><code>mlflow.kubeflow.org</code></p></td><td><p><code>experiments</code></p></td><td><p><code>create</code>, <code>get</code></p></td><td><p>Create and access MLflow experiments for result tracking.</p></td></tr>
</tbody>
</table>
