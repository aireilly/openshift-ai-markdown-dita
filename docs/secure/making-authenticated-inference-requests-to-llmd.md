---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Make authenticated inference requests to Distributed Inference with llm-d {#making-authenticated-inference-requests-to-llmd}

When you enable authentication for an `LLMInferenceService`, you must include a valid JSON web token \(JWT\) in your inference requests. You can generate a token from a ServiceAccount or use an OIDC token from an identity provider.

## Prerequisites

-   You have enabled authentication for your `LLMInferenceService` as described in *Enabling authentication and authorization for an LLM inference service*.
-   You have access to the OpenShift CLI \(`oc`\).
-   You have the inference endpoint URL for your deployed model.

## Procedure

1.  Create a ServiceAccount with permissions to access the `LLMInferenceService`:

    ```bash
    oc create serviceaccount llm-user -n <namespace>
    ```

2.  Create a Role that grants permission to get the `LLMInferenceService`:

    ```bash
    oc apply -f - <<EOF
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: llm-inference-viewer
      namespace: <namespace>
    rules:
    - apiGroups: ["serving.kserve.io"]
      resources: ["llminferenceservices"]
      verbs: ["get"]
      resourceNames: ["<llm-inference-service-name>"]
    EOF
    ```

3.  Bind the Role to the ServiceAccount:

    ```bash
    oc create rolebinding llm-user-binding \
      --role=llm-inference-viewer \
      --serviceaccount=<namespace>:llm-user \
      -n <namespace>
    ```

4.  Generate a JWT token from the ServiceAccount:

    ```bash
    TOKEN=$(oc create token llm-user -n <namespace> --duration=1h)
    ```

    The `--duration` flag sets the token validity period. Adjust this value based on your workload requirements. For production use, consider using a shorter duration or integrating with an OIDC provider.


## Verification

-   Verify that the authenticated request was successful:

    ```bash
    curl -v https://<inference-endpoint-url>/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer ${TOKEN}" \
      -d '{
        "model": "<model-name>",
        "messages": [{
          "role": "user",
          "content": "What is Red Hat OpenShift AI?"
        }]
      }'
    ```

    A successful response indicates that authentication is working correctly.

-   Verify that requests without authentication are rejected:

    ```bash
    curl -v https://<inference-endpoint-url>/v1/chat/completions \
      -H "Content-Type: application/json" \
      -d '{
        "model": "<model-name>",
        "messages": [{
          "role": "user",
          "content": "What is Red Hat OpenShift AI?"
        }]
      }'
    ```

    The request returns a `401 Unauthorized` response with a message indicating that authentication is required.

-   Verify that requests with an invalid or expired token are rejected:

    ```bash
    curl -v https://<inference-endpoint-url>/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer invalid-token" \
      -d '{
        "model": "<model-name>",
        "messages": [{
          "role": "user",
          "content": "What is Red Hat OpenShift AI?"
        }]
      }'
    ```

    The request returns a `401 Unauthorized` response, confirming that invalid tokens are rejected.


## Additional resources

-   [Understanding authentication](https://docs.redhat.com/en/documentation/openshift_container_platform/4.22/html/authentication_and_authorization/understanding-authentication)
-   [Using bound service account tokens](https://docs.openshift.com/container-platform/latest/authentication/bound-service-account-tokens.html)
