---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install distributed tracing prerequisite Operators {#installing-distributed-tracing-prerequisites}

Install the Red Hat build of Tempo Operator required for distributed tracing support in Distributed Inference with llm-d deployments. The Tempo Operator manages the lifecycle of trace storage and query components.

## Prerequisites

-   You have an OpenShift Container Platform 4.19.9\+ cluster.
-   You have `cluster-admin` access.
-   You have installed the OpenShift CLI \(`oc`\).
-   You have configured access to your cluster.

## Procedure

1.  Install the Red Hat build of Tempo Operator:

    1.  On OpenShift 4.20 and later, install from the **software catalog**

        <div>

        -   On OpenShift 4.19, install from the **OperatorHub**.

        </div>
    2.  Search for **Red Hat build of Tempo**.

    3.  Select the Operator from the **redhat-operators** catalog.

    4.  Click **Install**.

    5.  On the **Install Operator** page, accept the default settings and click **Install**.

2.  Verify the Tempo Operator installation:

    ```terminal
    $ oc get csv -n openshift-operators | grep tempo
    ```


## Verification

-   The Tempo Operator CSV shows `Succeeded` status.
-   The Tempo Operator pod is running in the `openshift-operators` namespace:

    ```terminal
    $ oc get pods -n openshift-operators | grep tempo
    ```


## Additional resources

-   [Enabling Distributed Inference with llm-d](../deploy/enabling-distributed-inference.dita)
