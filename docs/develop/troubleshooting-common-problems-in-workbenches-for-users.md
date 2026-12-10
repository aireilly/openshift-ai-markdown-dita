---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Common workbench problems for users {#troubleshooting-common-problems-in-workbenches-for-users}

If you are seeing errors in Red Hat OpenShift AI related to Jupyter, your Jupyter notebooks, or your workbench, review the following troubleshooting scenarios to identify the cause and resolve the issue.

If you cannot see your problem here or in the release notes, contact Red Hat Support.

I see a **403: Forbidden** error when I log in to Jupyter
:   **Problem** If your cluster administrator has configured OpenShift AI user groups, your username might not be added to the default user group or the default administrator group for OpenShift AI.

    **Resolution** Contact your cluster administrator so that they can add you to the correct group/s.

My workbench does not start
:   **Problem** The OpenShift cluster that hosts your workbench might not have access to enough resources, or the workbench pod might have failed.

    **Resolution** Check the logs in the **Events** section in OpenShift for error messages associated with the problem. For example:

    ```
    Server requested
    2021-10-28T13:31:29.830991Z [Warning] 0/7 nodes are available: 2 Insufficient memory,
    2 node(s) had taint {node-role.kubernetes.io/infra: }, that the pod didn't tolerate, 3 node(s) had taint {node-role.kubernetes.io/master: },
    that the pod didn't tolerate.
    ```

    Contact your cluster administrator with details of any relevant error messages so that they can perform further checks.

Workbench fails to start after a referenced secret is deleted
:   **Problem** A Kubernetes Secret that was referenced as an environment variable was deleted from the project namespace. The workbench container specification still references the deleted secret, causing a `CreateContainerConfigError` in the Events section.

    **Resolution** Open the workbench edit form, locate the danger alert for the missing secret in the **Environment variables** section, and click **Remove this reference** to remove the broken reference. Then click **Update workbench**.

    For more information, see [Troubleshooting existing secret references in workbenches](troubleshooting-existing-secret-references-in-workbenches.md).

I see a **database or disk is full** error or a **no space left on device** error when I run my notebook cells
:   **Problem** You might have run out of storage space on your workbench.

    **Resolution** Contact your cluster administrator so that they can perform further checks.
