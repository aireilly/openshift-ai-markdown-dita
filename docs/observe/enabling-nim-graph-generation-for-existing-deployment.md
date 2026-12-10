---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable graph generation for an existing NIM deployment {#enabling-nim-graph-generation-for-existing-deployment}

Enable graph generation for an existing NIM deployment by adding annotations to the `ServingRuntime` configuration.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have an existing NIM deployment in OpenShift AI.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI \(`oc`\).

2.  Confirm the name of the `ServingRuntime` associated with your NIM deployment:

    ```
    oc get servingruntime -n <namespace>
    ```

    Replace `<namespace>` with the namespace of the project where your NIM model is deployed.

3.  Check for an existing `metadata.annotations` section in the `ServingRuntime` configuration:

    ```
    oc get servingruntime -n  <namespace> <servingruntime-name> -o json | jq '.metadata.annotations'
    ```

    Replace &lt;servingruntime-name&gt; with the name of the `ServingRuntime` from the previous step.

4.  Perform one of the following actions:

    1.  If the `metadata.annotations` section is not present in the configuration, add the section with the required annotations:

        ```
        oc patch servingruntime -n <namespace> <servingruntime-name> --type json --patch \
         '[{"op": "add", "path": "/metadata/annotations", "value": {"runtimes.opendatahub.io/nvidia-nim": "true"}}]'
        ```

        You see output similar to the following:

        ```
        servingruntime.serving.kserve.io/nim-serving-runtime patched
        ```

    2.  If there is an existing `metadata.annotations` section, add the required annotations to the section:

        ```
        oc patch servingruntime -n <project-namespace> <runtime-name> --type json --patch \
         '[{"op": "add", "path": "/metadata/annotations/runtimes.opendatahub.io~1nvidia-nim", "value": "true"}]'
        ```

        You see output similar to the following:

        ```
        servingruntime.serving.kserve.io/nim-serving-runtime patched
        ```


## Verification

-   Confirm that the annotation has been added to the `ServingRuntime` of your existing NIM deployment.

    ```
    oc get servingruntime -n <namespace> <servingruntime-name> -o json | jq '.metadata.annotations'
    ```

    The annotation that you added is displayed in the output:

    ```
    ...
    "runtimes.opendatahub.io/nvidia-nim": "true"
    ```

    !!! note
        For metrics to be available for graph generation, you must also enable metrics collection for your deployment. For more information, see [Enabling metrics collection for an existing NIM deployment](enabling-nim-metrics-collection-for-existing-deployment.md).
