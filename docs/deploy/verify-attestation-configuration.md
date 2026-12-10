---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify attestation configuration {#proc_verify_attestation}

Test that confidential workloads can successfully complete remote attestation and retrieve secrets from the Key Broker Service.

## Prerequisites

-   Red Hat OpenShift Sandboxed Containers is installed and configured for confidential containers.
-   Red Hat build of Trustee is deployed and running.
-   A confidential RuntimeClass is available \(`kata-cc`, `kata-cc-nvidia-gpu`, or `kata-remote`\).
-   At least one test secret is registered in Trustee.

## About this task

Before deploying confidential models, verify that the attestation flow works end to end. This smoke test deploys a simple confidential pod that attempts to fetch a known secret from Trustee. Success confirms that attestation policies are correctly configured and the Key Broker Service can release secrets to attested workloads.

!!! important
    The confidential pod requires CoCo initdata configuration \(either through KataConfig or pod annotations\) that provides the KBS URL and certificates. Without this configuration, the Attestation Agent \(AA\) and Confidential Data Hub \(CDH\) cannot communicate with Trustee, and the test will fail with a false "attestation failed" message.

## Procedure

1.  Create a test secret in Trustee.

    ```
    # Create a test secret
    echo "attestation-test-passed" | oc create secret generic attestation-test \
      --from-file=key=/dev/stdin \
      -n trustee-operator-system
    
    # Get the KbsConfig name
    KBSCONFIG=$(oc get kbsconfig -n trustee-operator-system -o name | head -1)
    
    # Register the secret with Trustee
    oc patch "$KBSCONFIG" -n trustee-operator-system \
      --type=json \
      -p='[{"op":"add","path":"/spec/kbsSecretResources/-","value":"attestation-test"}]'
    
    # Restart Trustee to load the secret
    oc delete pod -l app=kbs -n trustee-operator-system
    ```

    Wait for the Trustee pod to restart and become ready.

2.  Create a test namespace and confidential workload.

    ```
    oc create namespace attestation-test
    ```

3.  For bare metal with `kata-cc` or `kata-cc-nvidia-gpu`, deploy a CPU-based attestation test pod.

    The pod requires CoCo initdata configuration. Verify that your `KataConfig` includes the KBS URL and certificates, or add them as pod annotations. If CDH is not available at `http://127.0.0.1:8006`, update the CDH endpoint in the test command to match your configuration.

    ```
    cat <<'EOF' | oc apply -f -
    apiVersion: v1
    kind: Pod
    metadata:
      name: coco-attestation-test
      namespace: attestation-test
    spec:
      runtimeClassName: kata-cc
      restartPolicy: Never
      containers:
      - name: test
        image: registry.access.redhat.com/ubi9/ubi:latest
        command:
        - /bin/bash
        - -c
        - |
          echo "Testing attestation..."
          # Attempt to fetch secret via CDH (runs at localhost:8006 in CoCo guest)
          SECRET=$(curl -s http://127.0.0.1:8006/cdh/resource/default/attestation-test/key 2>&1)
          if echo "$SECRET" | grep -q "attestation-test-passed"; then
            echo "✓ ATTESTATION SUCCESS: Retrieved secret from KBS"
            echo "Secret content: $SECRET"
            exit 0
          else
            echo "✗ ATTESTATION FAILED: Could not retrieve secret"
            echo "Response: $SECRET"
            exit 1
          fi
    EOF
    ```

    For GPU nodes, use `kata-cc-nvidia-gpu` instead of `kata-cc`.

4.  For Azure with `kata-remote`, deploy a peer pod attestation test.

    The peer pod requires CoCo initdata configuration with KBS URL and certificates. Verify that your peer-pods configuration includes the Trustee connection details. If CDH is not available at `http://127.0.0.1:8006`, update the CDH endpoint in the test command to match your configuration.

    ```
    cat <<'EOF' | oc apply -f -
    apiVersion: v1
    kind: Pod
    metadata:
      name: coco-attestation-test
      namespace: attestation-test
    spec:
      runtimeClassName: kata-remote
      restartPolicy: Never
      containers:
      - name: test
        image: registry.access.redhat.com/ubi9/ubi:latest
        command:
        - /bin/bash
        - -c
        - |
          echo "Testing attestation..."
          SECRET=$(curl -s http://127.0.0.1:8006/cdh/resource/default/attestation-test/key 2>&1)
          if echo "$SECRET" | grep -q "attestation-test-passed"; then
            echo "✓ ATTESTATION SUCCESS"
            echo "Secret: $SECRET"
            exit 0
          else
            echo "✗ ATTESTATION FAILED"
            echo "Response: $SECRET"
            exit 1
          fi
    EOF
    ```

5.  Monitor the test pod and check the results.

    ```
    oc get pod coco-attestation-test -n attestation-test -w
    
    # Once the pod completes, check the logs
    oc logs coco-attestation-test -n attestation-test
    ```

    **Troubleshooting attestation failures:**

    -   If the pod fails to start: Verify the RuntimeClass is correctly configured and available on the node.
    -   If CDH returns "connection refused" or similar errors: Verify that CoCo initdata is configured with the KBS URL and certificates. Check `KataConfig` for initdata settings or verify peer-pods configuration includes Trustee connection details. Without proper initdata, the Attestation Agent \(AA\) and Confidential Data Hub \(CDH\) cannot communicate with Trustee.
    -   If CDH returns errors: Check Trustee logs \(`oc logs -l app=kbs -n trustee-operator-system`\) for attestation policy failures.
    -   If the secret is not found: Verify the secret was registered correctly in Trustee's KbsConfig.
    -   For hardware attestation errors: Verify that TEE hardware \(Intel TDX or AMD SEV-SNP\) is enabled in BIOS and that attestation policies match your hardware configuration.
    Successful attestation logs:

    ```
    Testing attestation...
    ✓ ATTESTATION SUCCESS: Retrieved secret from KBS
    Secret content: attestation-test-passed
    ```

6.  Clean up the test resources.

    ```
    oc delete namespace attestation-test
    ```

    !!! tip
        Keep the test secret registered in Trustee for future verification, or remove it if no longer needed.


## Verification

Attestation is working correctly. Confidential workloads can successfully complete hardware attestation and retrieve secrets from the Key Broker Service. You can now proceed with deploying confidential models.

## Next steps

If attestation fails, do not proceed with confidential model deployment. The model decryption keys will not be released without successful attestation, and deployments will fail.
