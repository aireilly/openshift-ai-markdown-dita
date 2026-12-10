---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Stop a project workbench using the OpenShift CLI \(`oc`\) {#stopping-a-project-workbench-cli}

You can stop a running workbench by using the OpenShift CLI \(`oc`\).

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that has a workbench.
-   You have a running workbench that you want to stop.
-   You have installed the OpenShift CLI \(`oc`\)
-   You have write access to the namespace where the workbench is deployed.

## Procedure

1.  In a terminal, run the following command to annotate the notebook resource with a stop timestamp:

    ```terminal
    $ oc annotate notebook <name> -n <namespace> \
    "kubeflow-resource-stopped=$(date -u +%Y-%m-%dT%H:%M:%SZ)" --overwrite
    ```

    where:

    `<name>`
    :   Specifies the name of the workbench.

    `<namespace>`
    :   Specifies the name of the project.


## Verification

-   Run the following command and verify that the `kubeflow-resource-stopped` annotation is present:

    ```terminal
    $ oc get notebook <name> -n <namespace> -o jsonpath='{.metadata.annotations.kubeflow-resource-stopped}'
    ```
