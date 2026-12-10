---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure OGX with OAuth authentication {#auth-on-ogx}

You can configure OGX to use role-based access control \(RBAC\) for model access with OAuth authentication on OpenShift AI. The following example shows how to configure OGX so that all authenticated users can access a vLLM model, while only specific users can access an OpenAI model. This example uses Keycloak to issue and validate tokens.

## Prerequisites

-   You have installed OpenShift 4.19 or later.
-   You have logged in to Red Hat OpenShift AI.
-   You have cluster-admin privileges for your OpenShift cluster.
-   You have a Keycloak instance configured with the following settings:
    -   Realm: `ogx-demo`
    -   Client: `ogx` with direct access grants enabled
    -   Role: `inference_max`
    -   A protocol mapper that adds realm roles to the access token under the `ogx_roles` claim
    -   Two test users:
        -   `user1` with no assigned roles
        -   `user2` assigned the `inference_max` role
-   You have saved the Keycloak client secret for token requests.
-   Your Keycloak server is reachable at [`https://my-keycloak-server.com`](https://my-keycloak-server.com).
-   You have installed the OpenShift CLI \(`oc`\) as described in the documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

This procedure assumes that the Keycloak server is available at [`https://my-keycloak-server.com`](https://my-keycloak-server.com).

!!! important
    When you access OGX APIs, the required base URL depends on the client that you use.

    -   For OpenAI-compatible clients or raw HTTP requests, include the `/v1` path suffix in the base URL.

        For example, [`http://ogx-service:8321/v1`](http://ogx-service:8321/v1)

    -   For the `OGXClient` SDK, do not include the `/v1` path suffix in the base URL.

        For example, [`http://ogx-service:8321`](http://ogx-service:8321)


    If you use an incorrect base URL, requests fail.

## Procedure

1.  To configure OGX to use role-based access control \(RBAC\) for model access, view and verify the OAuth provider token structure.

    1.  Generate a Keycloak test token by running the following command:

        ```terminal
        $ curl -d client_id=ogx -d client_secret=YOUR_CLIENT_SECRET -d username=user1 -d password=user-password -d grant_type=password https://my-keycloak-server.com/realms/ogx-demo/protocol/openid-connect/token | jq -r .access_token > test.token
        ```

    2.  View the token claims by running the following command:

        ```terminal
        $ cat test.token | cut -d . -f 2 | base64 -d 2>/dev/null | jq .
        ```


    **Example token structure from Keycloak**

    ```terminal
    {
      "iss": "https://my-keycloak-server.com/realms/ogx-demo",
      "aud": "account",
      "sub": "761cdc99-80e5-4506-9b9e-26a67a8566f7",
      "preferred_username": "user1",
      "ogx_roles": [
        "inference_max"
      ]
    }
    ```

2.  Update your existing `run.yaml` file to add the OAuth parameters.

    **Example OAuth parameters in the `run.yaml` file**

    ```yaml
    server:
      port: 8321
      auth:
        provider_config:
          type: "oauth2_token"
          jwks:
            uri: "https://my-keycloak-server.com/realms/ogx-demo/protocol/openid-connect/certs" # Specify your Keycloak host and realm
            key_recheck_period: 3600
          issuer: "https://my-keycloak-server.com/realms/ogx-demo" # Specify your Keycloak host and realm
          audience: "account"
          verify_tls: true
          claims_mapping:
            ogx_roles: "roles" # Maps the ogx_roles claim to the roles field
        access_policy:
          - permit: # Allows all authenticated users to access vLLM models.
              actions: [read]
              resource: model::vllm-inference/llama-3-2-3b
            description: Allow all authenticated users to access the Llama 3.2 model
          - permit: # Restricts OpenAI models to users with the inference_max role.
              actions: [read]
              resource: model::openai/gpt-4o-mini
            when: user with inference_max in roles
            description: Allow only users with the inference_max role to access OpenAI models
    ```

    -   Specify your Keycloak host and realm in the URL.
    -   Maps the `ogx_roles` claim from the token to the `roles` field.
    -   Allows all authenticated users to access vLLM models.
    -   Restricts OpenAI models to users with the `inference_max` role.
3.  Create a ConfigMap that uses the updated `run.yaml` configuration by running the following command:

    ```terminal
    $ oc create configmap ogx-custom-config --from-file=run.yaml=run.yaml -n redhat-ods-operator
    ```

4.  Create a `ogx-server.yaml` file with the following content:

    ```yaml
    apiVersion: ogx.io/v1beta1
    kind: OGXServer
    metadata:
      name: ogx-server
      namespace: redhat-ods-operator
    spec:
      distribution:
        name: rh-dev
      workload:
        replicas: 1
        overrides:
          env:
            # vLLM provider configuration
            - name: VLLM_URL
              value: "https://your-vllm-service:8000/v1"
            - name: VLLM_API_TOKEN
              value: "your-vllm-token"
            - name: VLLM_TLS_VERIFY
              value: "false"
            # OpenAI provider configuration
            - name: OPENAI_API_KEY
              value: "your-openai-api-key"
            - name: OPENAI_BASE_URL
              value: "https://api.openai.com/v1"
      userConfig:
        configMapName: ogx-custom-config
        configMapNamespace: redhat-ods-operator
    ```

5.  Apply the distribution by running the following command:

    ```terminal
    $ oc apply -f ogx-server.yaml
    ```

6.  Wait for the distribution to be ready by running the following command:

    ```terminal
    $ oc wait --for=jsonpath='{.status.phase}'=Ready ogxserver/ogx-server -n redhat-ods-operator --timeout=300s
    ```

7.  Generate OAuth tokens for each user account to authenticate API requests.

    1.  To request a basic access token and save it to a `user1.token` file, run the following command:

        ```terminal
        $ curl -d client_id=ogx \
          -d client_secret=YOUR_CLIENT_SECRET \
          -d username=user1 \
          -d password=user1-password \
          -d grant_type=password \
          https://my-keycloak-server.com/realms/ogx-demo/protocol/openid-connect/token \
          | jq -r .access_token > user1.token
        ```

    2.  To request a token for the privileged user and save it to a `user2.token` file, run the following command:

        ```terminal
        $ curl -d client_id=ogx \
          -d client_secret=YOUR_CLIENT_SECRET \
          -d username=user2 \
          -d password=user2-password \
          -d grant_type=password \
          https://my-keycloak-server.com/realms/ogx-demo/protocol/openid-connect/token \
          | jq -r .access_token > user2.token
        ```

    3.  Verify the token claims by running the following command:

        ```terminal
        $ cat user2.token | cut -d . -f 2 | base64 -d 2>/dev/null | jq .
        ```


## Verification

1.  Set the OGX service URL:

    ```terminal
    $ export OGX_HOST="http://<ogx-host>:8321"
    ```

2.  Verify basic access for `user1`, who has no privileged roles.

    Load the token:

    ```terminal
    $ USER1_TOKEN=$(cat user1.token)
    ```

    Confirm that `user1` can access the vLLM-served model:

    ```terminal
    $ curl -s -o /dev/null -w "%{http_code}\n" \
      -X POST "${OGX_HOST}/v1/openai/chat/completions" \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer ${USER1_TOKEN}" \
      -d '{"model":"vllm-inference/llama-3-2-3b","messages":[{"role":"user","content":"Hello!"}],"max_tokens":50}'
    ```

    Expected result: HTTP `200`.

    Confirm that `user1` is denied access to the restricted OpenAI model:

    ```terminal
    $ curl -s -o /dev/null -w "%{http_code}\n" \
      -X POST "${OGX_HOST}/v1/openai/chat/completions" \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer ${USER1_TOKEN}" \
      -d '{"model":"openai/gpt-4o-mini","messages":[{"role":"user","content":"Hello!"}],"max_tokens":50}'
    ```

    Expected result: HTTP `403`.

3.  Verify privileged access for `user2`, who is assigned the `inference_max` role.

    Load the token:

    ```terminal
    $ USER2_TOKEN=$(cat user2.token)
    ```

    Confirm that `user2` can access both models:

    ```terminal
    $ curl -s -o /dev/null -w "%{http_code}\n" \
      -X POST "${OGX_HOST}/v1/openai/chat/completions" \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer ${USER2_TOKEN}" \
      -d '{"model":"vllm-inference/llama-3-2-3b","messages":[{"role":"user","content":"Hello!"}],"max_tokens":50}'
    ```

    ```terminal
    $ curl -s -o /dev/null -w "%{http_code}\n" \
      -X POST "${OGX_HOST}/v1/openai/chat/completions" \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer ${USER2_TOKEN}" \
      -d '{"model":"openai/gpt-4o-mini","messages":[{"role":"user","content":"Hello!"}],"max_tokens":50}'
    ```

    Expected result: HTTP `200` for both requests.

4.  Verify that requests without a Bearer token are denied.

    ```terminal
    $ curl -s -o /dev/null -w "%{http_code}\n" \
      -X POST "${OGX_HOST}/v1/openai/chat/completions" \
      -H "Content-Type: application/json" \
      -d '{"model":"vllm-inference/llama-3-2-3b","messages":[{"role":"user","content":"Hello!"}],"max_tokens":50}'
    ```

    Expected result: HTTP `401`.
