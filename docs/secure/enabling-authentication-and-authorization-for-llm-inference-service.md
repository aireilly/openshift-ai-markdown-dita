---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable authentication and authorization for an LLM inference service {#enabling-authentication-and-authorization-for-llm-inference-service}

In OpenShift AI 3.0 and later, platform authentication for `LLMInferenceService` resources uses Red Hat Connectivity Link to validate inference requests at the gateway. When Red Hat Connectivity Link is installed, this protection is enabled by default on each resource. Disable platform authentication on a resource only when Red Hat Connectivity Link is not installed or when you enforce access through another security layer, by setting `security.opendatahub.io/enable-auth: "false"` on the `LLMInferenceService`.

## Prerequisites

-   You have created an `LLMInferenceService` resource as described in *Enabling Distributed Inference with llm-d*.
-   You have access to the OpenShift CLI \(`oc`\).

## About this task

!!! note
    If Red Hat Connectivity Link is not installed, the `DataScienceCluster` shows an informational warning that platform authentication is unavailable. You can still deploy `LLMInferenceService` resources by disabling platform authentication on each resource. For the disable procedure, see [Configure authentication for LLMInferenceService resources](configure-llminferenceservice-authentication.md).

## Procedure

1.  Disable platform authentication when Red Hat Connectivity Link is not installed or you do not want platform authentication on the resource:

    ```terminal
    $ oc annotate llminferenceservice <LLMISVC-NAME> -n <LLMISVC-NAMESPACE> security.opendatahub.io/enable-auth='false' --overwrite
    ```

    Replace *&lt;LLMISVC-NAME&gt;* with your `LLMInferenceService` name and *&lt;LLMISVC-NAMESPACE&gt;* with your project namespace. The `--overwrite` flag is required if the annotation already exists on the resource.

    Alternatively, include the annotation in the `LLMInferenceService` manifest before you deploy the resource:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: <LLMISVC-NAME>
      annotations:
        security.opendatahub.io/enable-auth: "false"
    spec:
      ...
    ```

2.  To enable or re-enable platform authentication, complete the following prerequisites and annotate the resource:

    -   You have configured Red Hat Connectivity Link for Distributed Inference with llm-d as described in [Configuring authentication for Distributed Inference with llm-d using Red Hat Connectivity Link](configuring-authentication-for-llmd.md).

        By default, platform authentication is enabled when Red Hat Connectivity Link is installed. To explicitly enable authentication or to re-enable it after disabling, annotate your `LLMInferenceService` resource:

        ```yaml
        apiVersion: serving.kserve.io/v1alpha1
        kind: LLMInferenceService
        metadata:
          name: sample-llm-inference-service
          annotations:
            security.opendatahub.io/enable-auth: "true"
        spec:
          replicas: 2
          model:
            uri: hf://RedHatAI/Qwen3-8B-FP8-dynamic
            name: RedHatAI/Qwen3-8B-FP8-dynamic
          router:
            route: {}
            gateway: {}
            scheduler: {}
            template:
              containers:
              - name: main
                resources:
                  limits:
                    cpu: '4'
                    memory: 32Gi
                    nvidia.com/gpu: "1"
                  requests:
                    cpu: '2'
                    memory: 16Gi
                    nvidia.com/gpu: "1"
        ```

3.  Apply the configuration:

    ```terminal
    $ oc apply -f <llm-inference-service-file>.yaml
    ```


## Verification

-   Confirm that the `LLMInferenceService` resource has the expected annotation:

    ```terminal
    $ oc get llminferenceservice <LLMISVC-NAME> -n <LLMISVC-NAMESPACE> -o jsonpath='{.metadata.annotations.security\.opendatahub\.io/enable-auth}'
    ```

    When platform authentication is enabled, the command returns `true`. When platform authentication is disabled, the command returns `false`.

-   If platform authentication is enabled, verify that the inference service is protected by attempting to access it without authentication:

    ```terminal
    $ curl -v https://<inference-endpoint-url>/v1/models
    ```

    The request returns a `401 Unauthorized` response, confirming that unauthenticated requests are rejected.


!!! important
    When using controlled deployment with routing groups, all members of a routing group must have the same authentication posture. The `security.opendatahub.io/enable-auth` annotation must have the same value, either `"true"` or `"false"`, on every `LLMInferenceService` in the group.

    If the authentication posture does not match across members, the controller emits an `AuthPostureMismatch` warning event. A member annotated with `security.opendatahub.io/enable-auth: "false"` receives an anonymous `AuthPolicy` on its own `HTTPRoute`. Members with gateway-level authentication enabled have no per-route policy and are protected by the gateway-scoped policy. Because every member’s route carries the same publisher-path rule, Gateway API conflict resolution selects the oldest matching route for the shared publisher path. If the oldest member, typically the production version, has authentication disabled, its anonymous policy applies to the publisher path for the entire group. Authentication is enabled by default. Only an explicit `security.opendatahub.io/enable-auth: "false"` annotation disables authentication.

    To check for authentication posture mismatches in a routing group:

    ```terminal
    $ oc get events -n <namespace> --field-selector reason=AuthPostureMismatch
    ```

    To resolve a mismatch, update the deviating member’s annotation to match the other group members:

    ```terminal
    $ oc annotate llminferenceservice <deviating-llmisvc-name> -n <namespace> \
        security.opendatahub.io/enable-auth='true' --overwrite
    ```

## Additional resources

-   [Override your Gateway policies for auth and rate limiting](https://docs.redhat.com/en/documentation/red_hat_connectivity_link/1.3/html/deploying_red_hat_connectivity_link/rhcl-config-deploy-gateway-policies)
