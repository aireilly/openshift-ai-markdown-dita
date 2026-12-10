---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable external resource access for LMEval jobs using the CLI {#enabling-online-access-and-remote-code-execution-lmeval-jobs-using-the-cli}

You can enable online access using the CLI for LMEval jobs by setting the `allowOnline` specification to `true` in the `LMEvalJob` custom resource \(CR\). You can also enable remote code execution by setting the `allowCodeExecution` specification to `true`. Both modes can be used at the same time.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have downloaded and installed the OpenShift AI command-line interface \(CLI\). See [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli).

## About this task

!!! important
    Enabling online access or code execution involves a security risk. Only use these configurations if you trust the source\(s\).

## Procedure

1.  Get the current `DataScienceCluster` resource, which is located in the `redhat-ods-operator` namespace:

    ```terminal
    $ oc get datasciencecluster -n redhat-ods-operator
    ```

    **Example output**

    ```terminal
    NAME                 AGE
    default-dsc          10d
    ```

2.  Enable online access and code execution for the cluster in the `DataScienceCluster` resource with the `permitOnline` and `permitCodeExecution` specifications. For example, create a file named `allow-online-code-exec-dsc.yaml` with the following contents:

    **Example `allow-online-code-exec-dsc.yaml` resource enabling online access and remote code execution**

    ```yaml
    apiVersion: datasciencecluster.opendatahub.io/v2
    kind: DataScienceCluster
    metadata:
      name: default-dsc
    spec:
    # ...
      components:
        trustyai:
          managementState: Managed
          eval:
            lmeval:
               permitOnline: allow
               permitCodeExecution: allow
    # ...
    ```

    The `permitCodeExecution` and `permitOnline` settings are disabled by default with a value of `deny`. You must explicitly enable these settings in the `DataScienceCluster` resource for the `LMEvalJob` instance to enable internet access or permission to run any externally downloaded code.

3.  Apply the updated `DataScienceCluster`:

    ```terminal
    $ oc apply -f allow-online-code-exec-dsc.yaml -n redhat-ods-operator
    ```

    1.  Optional: Run the following command to check that the `DataScienceCluster` is in a healthy state:

        ```terminal
        $ oc get datasciencecluster default-dsc
        ```

        **Example output**

        ```terminal
        NAME          READY   REASON
        default-dsc   True
        ```

4.  For new LMEval jobs, define the job in a YAML file as shown in the following example. This configuration requests both internet access, with `allowOnline: true`, and permission for remote code execution with, `allowCodeExecution: true`:

    **Example lmevaljob-with-online-code-exec.yaml**

    ```yaml
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: LMEvalJob
    metadata:
      name: lmevaljob-with-online-code-exec
      namespace: <your_namespace>
    spec:
    # ...
      allowOnline: true
      allowCodeExecution: true
    # ...
    ```

    The `allowOnline` and `allowCodeExecution` settings are disabled by default with a value of `false` in the `LMEvalJob` CR.

5.  Deploy the LMEval Job:

    ```terminal
    $ oc apply -f lmevaljob-with-online-code-exec.yaml -n <your_namespace>
    ```

    !!! important
        If you upgrade to version 2.25, some TrustyAI `LMEvalJob` CR configuration values might be overwritten. The new deployment prioritizes the value on the 2.25 version `DataScienceCluster`. Existing LMEval jobs are unaffected. Verify that all `DataScienceCluster` values are explicitly defined and validated during installation.


## Verification

1.  Run the following command to verify that the `DataScienceCluster` has the updated fields:

    ```terminal
    $ oc get datasciencecluster default-dsc -n redhat-ods-operator -o "jsonpath={.data}"
    ```

2.  Run the following command to verify that the `trustyai-dsc-config` ConfigMap has the same flag values set in the `DataScienceCluster`.

    ```terminal
    $ oc get configmaps trustyai-dsc-config -n redhat-ods-applications -o "jsonpath={.spec.components.trustyai.eval.lmeval}"
    ```

    **Example output**

    ```terminal
    {"eval.lmeval.permitCodeExecution":"true","eval.lmeval.permitOnline":"true"}
    ```
