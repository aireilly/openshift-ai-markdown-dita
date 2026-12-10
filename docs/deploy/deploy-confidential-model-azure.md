---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a confidential model on Azure {#proc_deploy_confidential_model_azure}

Deploy encrypted machine learning models on Azure cloud infrastructure using KServe with confidential container support.

## Prerequisites

-   You have met all prerequisites for confidential model serving.
-   Your OpenShift cluster is running on Azure with confidential VMs that support Intel TDX or AMD SEV-SNP.
-   The `kata-remote` RuntimeClass is available on the cluster for peer pod execution.
-   You have encrypted your model artifacts using JWE Compact Serialization format.
-   You have cluster administrator access to register keys with Trustee.

## About this task

On Azure, confidential model serving uses peer pods with the `kata-remote` RuntimeClass. This deploys the model server inside a confidential VM that runs separately from the host cluster nodes.

!!! note
    Azure deployments use encrypted emptyDir volumes for scratch storage and do not require LUKS disk encryption or block PVCs. LUKS encryption is only used for bare metal deployments.

## Procedure

1.  Register the model decryption key with Trustee.

    1.  Create a Kubernetes secret containing the decryption key in the Trustee namespace.

        ```
        oc create secret generic model-key \
          --from-file=key=modelkey.bin \
          -n trustee-operator-system
        ```

        Where:

        -   *model-key* is the name of the secret resource.
        -   *modelkey.bin* is the file containing the raw key bytes or the full JWK JSON.
    2.  Get the name of the `KbsConfig` resource.

        ```
        oc get kbsconfig -n trustee-operator-system
        ```

        Note the name of the KbsConfig resource \(commonly `trustee-config-kbs-config` or similar\).

    3.  Register the secret with the Trustee `KbsConfig` resource.

        ```
        oc patch kbsconfig kbsconfig-name \
          -n trustee-operator-system \
          --type=json \
          -p='[{"op": "add", "path": "/spec/kbsSecretResources/-", "value": "model-key"}]'
        ```

        Where *kbsconfig-name* is the name from the previous step.

    4.  Restart the Trustee pods to load the new secret resource.

        ```
        oc delete pod -l app=kbs -n trustee-operator-system
        ```


    !!! tip
        The resource ID for this key will be `kbs:///default/model-key/key`. You will reference this ID when deploying the model.

2.  Deploy a confidential `InferenceService` for ONNX or other non-LLM models.

    1.  Create an `InferenceService` YAML file with confidential parameters.

        ```
        apiVersion: serving.kserve.io/v1beta1
        kind: InferenceService
        metadata:
          name: encrypted-model
          namespace: kserve-demo
        spec:
          predictor:
            runtimeClassName: kata-remote
            serviceAccountName: sa-model-storage
            model:
              modelFormat:
                name: onnx
              runtime: kserve-ovms
              storageUri: s3://bucket-name/encrypted-model-path/
              confidential:
                enabled: true
                resourceId: kbs:///default/model-key/key
        ```

        Where:

        -   `runtimeClassName` is set to `kata-remote` for Azure peer pod deployment.
        -   `serviceAccountName` references a ServiceAccount bound to the secret containing object storage credentials.
        -   `storageUri` points to the location of the encrypted model artifacts.
        -   `confidential.enabled` is set to `true` to activate decryption in the storage initializer.
        -   `confidential.resourceId` specifies the KBS resource ID under which the decryption key was registered with Trustee.
    2.  Apply the `InferenceService` resource.

        ```
        oc apply -f inferenceservice.yaml
        ```

3.  Alternatively, deploy a confidential `LLMInferenceService` for large language models.

    1.  Create an `LLMInferenceService` YAML file with confidential parameters.

        ```
        apiVersion: serving.kserve.io/v1alpha2
        kind: LLMInferenceService
        metadata:
          name: encrypted-llm
          namespace: kserve-demo
        spec:
          template:
            runtimeClassName: kata-remote
            serviceAccountName: sa-model-storage
          model:
            uri: s3://bucket-name/encrypted-llm-path/
            confidential:
              enabled: true
              resourceId: kbs:///default/model-key/key
        ```

        Where:

        -   `spec.template.runtimeClassName` specifies the confidential RuntimeClass for the deployment environment.
        -   `spec.model.confidential.enabled` activates decryption in the storage initializer after model download completes.
        -   `spec.model.confidential.resourceId` specifies the KBS resource ID in the format `kbs:///default/model-key/key`.
        !!! important
            Ensure that the `serviceAccountName` references a ServiceAccount bound to the secret containing object storage credentials.

    2.  Apply the `LLMInferenceService` resource.

        ```
        oc apply -f llminferenceservice.yaml
        ```

4.  Verify that the confidential model deployment is running.

    1.  Check the status of the inference service.

        ```
        oc get inferenceservice encrypted-model -n kserve-demo
        ```

        Or for LLM deployments:

        ```
        oc get llminferenceservice encrypted-llm -n kserve-demo
        ```

        Wait for the `Ready` condition to be `True`. This indicates that model decryption completed successfully and the runtime container started.

    2.  Verify that the storage initializer completed model decryption.

        ```
        oc get pods -n kserve-demo
        oc logs pod-name -n kserve-demo -c storage-initializer
        ```

        The storage initializer logs should show successful key retrieval from the Key Broker Service and successful decryption of model artifacts.

    3.  Test the inference endpoint with a sample request.

        ```
        oc get route encrypted-model -n kserve-demo
        curl -X POST https://route-url/v1/chat/completions \
          -H "Content-Type: application/json" \
          -d '{"messages":[{"role":"user","content":"Hello"}]}'
        ```

        Or use the internal service endpoint for testing:

        ```
        oc run test-client --rm -i --restart=Never -n kserve-demo \
          --image=registry.access.redhat.com/ubi9/ubi:latest --command -- \
          curl -sS http://service-name.kserve-demo.svc.cluster.local/v1/models
        ```

        A successful response confirms that the confidential model is serving inference requests.


    **Troubleshooting deployment failures:**

    -   If `Ready=False`, check pod status: `oc describe pod pod-name -n kserve-demo`
    -   Check container logs for errors: `oc logs pod-name -n kserve-demo --all-containers`
    -   Common failures: attestation errors \(check KBS connectivity\), guest disk space errors \(runtime image too large\), or missing credentials \(check ServiceAccount binding\)

## Verification

Your confidential model is now deployed and serving inference requests. Model weights are decrypted only inside the confidential VM and are not accessible to the host cluster or cloud provider.

## Next steps

**Limitations:**

-   Model storage must use S3-compatible object storage with `s3://` URIs. The `oci://` and `pvc://` storage URI schemes are not supported when `confidential.enabled: true`.
-   Model encryption must use JWE Compact Serialization with `A256GCM` content encryption.
