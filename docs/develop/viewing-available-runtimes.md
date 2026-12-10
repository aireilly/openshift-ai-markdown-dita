---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View available runtimes {#viewing-available-runtimes}

View the details of a specific runtime.

## Prerequisites

-   You have installed the OpenShift CLI \(`oc`\).
-   You have access to an OpenShift cluster with Red Hat OpenShift AI installed.

## Procedure

1.  To list the available ClusterTrainingRuntimes in your cluster, run the following command:

    ```
    oc get clustertrainingruntime
    ```

    Example output:

    ```
    NAME                                             AGE
    torch-distributed                                5m
    torch-distributed-rocm                           5m
    torch-distributed-th03-cuda128-torch28-py312     5m
    training-hub                                     5m
    training-hub03-cuda128-torch28-py312             5m
    ```

2.  To view the details of a specific runtime, run the following command:

    ```
    oc get clustertrainingruntime torch-distributed -o yaml
    ```
