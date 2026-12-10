---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update LMEval job configuration using the web console {#updating-lmeval-job-configuration-using-the-web-console}

Follow these steps to enable online access \(`allowOnline`\) and remote code execution \(`allowCodeExecution`\) modes through the OpenShift AI web console for LMEval jobs.

## Prerequisites

-   You have cluster administrator privileges for your Red Hat OpenShift AI cluster.

## About this task

!!! important
    Enabling online access or code execution involves a security risk. Only use these configurations if you trust the source\(s\).

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Search for the **Red Hat OpenShift AI** Operator, and then click the Operator name to open the Operator details page.

4.  Click the **Data Science Cluster** tab.

5.  Click the default instance name \(for example, **default-dsc**\) to open the instance details page.

6.  Click the **YAML** tab to show the instance specifications.

7.  In the `spec:components:trustyai:eval:lmeval` section, set the `permitCodeExecution` and `permitOnline` fields to a value of `allow`:

    ```
    spec:
      components:
        trustyai:
          managementState: Managed
          eval:
            lmeval:
               permitOnline: allow
               permitCodeExecution: allow
    ```

8.  Click **Save**.

9.  From the **Project** drop-down list, select the project that contains the LMEval job you are working with.

10. From the **Resources** drop-down list, select the `LMEvalJob` instance that you are working with.

11. Click **Actions** → **Edit YAML**

12. Ensure that the `allowOnline` and `allowCodeExecution` are set to `true` to enable online access and code execution for this job when writing your `LMEvalJob` custom resource:

    ```yaml
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: LMEvalJob
    metadata:
      name: example-lmeval
    spec:
      allowOnline: true
      allowCodeExecution: true
    ```

13. Click **Save**.

    **Configuration keys for LMEvalJob custom resource**

    <table>
    <thead>
    <tr><th>Field</th><th>Default</th><th>Description</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>spec.allowOnline</code></p></td><td><p><code>false</code></p></td><td><p>Enables this job to access the internet (e.g., to download datasets or tokenizers).</p></td></tr>
    <tr><td><p><code>spec.allowCodeExecution</code></p></td><td><p><code>false</code></p></td><td><p>Allows this job to run code included with downloaded resources.</p></td></tr>
    </tbody>
    </table>
