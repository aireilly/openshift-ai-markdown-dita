---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable TrustyAI integration with KServe RawDeployment {#enabling-trustyai-kserve-integration}

To use the TrustyAI service with KServe RawDeployment mode, you must first update the KServe ConfigMap, then create another ConfigMap in your model’s namespace to hold the Certificate Authority \(CA\) certificate.

## Prerequisites

-   You have installed Red Hat OpenShift AI.
-   You have cluster administrator privileges for your OpenShift AI cluster.
-   You have access to a data science cluster that has TrustyAI enabled.
-   You have enabled the model serving platform.

## Procedure

1.  Update the KServe ConfigMap \(`inferenceservice-config`\) in the OpenShift AI UI:

    1.  From the OpenShift console, click **Workloads** → **ConfigMaps**.

    2.  From the project drop-down list, select the `redhat-ods-applications` namespace.

    3.  Find the `inferenceservice-config` ConfigMap.

    4.  Click the options menu \(⋮\) for that ConfigMap, and then click **Edit ConfigMap**.

    5.  Add the following parameters to the logger key:

        ```json
         "caBundle": "kserve-logger-ca-bundle",
         "caCertFile": "service-ca.crt",
         "tlsSkipVerify": false
        ```

    6.  Click **Save**.

2.  Create a ConfigMap in your model’s namespace to hold the CA certificate:

    1.  Click **Create Config Map**.

    2.  Enter the following code in the created ConfigMap:

        ```json
          apiVersion: v1
           kind: ConfigMap
           metadata:
             name: kserve-logger-ca-bundle
             namespace: <your-model-namespace>
             annotations:
               service.beta.openshift.io/inject-cabundle: "true"
           data: {}
        ```

3.  Click **Save**.

    !!! note
        The `caBundle` name can be any valid Kubernetes name, as long as it matches the name you used in the KServe ConfigMap. The `caCertFile` needs to match the cert name available in the CA bundle.


## Verification

When you send inferences to your KServe Raw model, TrustyAI acknowledges the data capture in the output logs.

!!! note
    If you do not observe any data on the Trusty AI logs, complete these configuration steps and redeploy the pod.
