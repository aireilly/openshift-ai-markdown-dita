---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure AWS Bedrock as an OGX inference provider {#ogx-aws-bedrock-deployment}

OGX now supports standard AWS Signature Version 4 \(SigV4\) signing for Amazon Bedrock requests. Using the `remote::bedrock` provider, OGX can use your existing AWS credentials and eliminates custom authentication plumbing and manual token management.

## Prerequisites

-   You have the OGX server CLI installed on your local machine.
-   You have `curl` and `jq` installed on your local machine.
-   You have the `openai` Python package installed on your local machine.
-   You have an AWS account with Amazon Bedrock enabled.
    -   Your IAM role or user has permission to invoke the target Bedrock model, for example `bedrock:InvokeModel`.
    -   If you use STS role assumption or IRSA, the trust relationship for the IAM role is configured to allow your identity to assume it.
    -   The Bedrock model you plan to use is available in your selected AWS region.

## About this task

**Key Benefits**

-   **Native AWS identity support:** Functions with IAM roles, IRSA, STS web identity, AWS profiles, and short-lived credentials.
-   **Minimal application changes:** Maintain your existing OpenAI-compatible client while OGX utilizes provider-specific authentication.
-   **Simplified operations:** Eliminates bearer token management workflows at the application layer.
-   **Backward compatible:** Preserves existing bearer token setups without breaking current implementations.

This procedure configures and runs OGX as a local standalone server that proxies inference requests to AWS Bedrock.

!!! note
    On IBM Z and IBM LinuxONE \(`s390x`\), AWS Bedrock as an OGX inference provider is not supported.

## Procedure

1.  Export your AWS region with the following command:

    ```terminal
    $ export AWS_DEFAULT_REGION=us-west-2
    ```

2.  Export the credentials for your environment. Choose the option that matches your AWS credential configuration:

    AWS CLI profile
    :   Use this option if you manage credentials with named AWS CLI profiles.

        ```terminal
        $ export AWS_PROFILE=default
        ```

        Replace `default` with your profile name.

    STS role assumption
    :   Use this option if your environment requires cross-account or scoped role access.

        ```terminal
        $ export AWS_ROLE_ARN=arn:aws:iam::<account_id>:role/<role_name>
        ```

        Your current credentials, such as an AWS CLI profile or environment variables, must have permission to assume this role.

    Web identity \(IRSA\)
    :   Use this option when running OGX inside an EKS pod configured with IAM Roles for Service Accounts. The token file is mounted automatically by the EKS pod identity webhook.

        ```terminal
        $ export AWS_ROLE_ARN=arn:aws:iam::<account_id>:role/<role_name>
        $ export AWS_WEB_IDENTITY_TOKEN_FILE=/var/run/secrets/eks.amazonaws.com/serviceaccount/token
        ```

        The token file path must match the mount configured in your pod’s service account.

3.  Create a `config.yaml` file that enables the `remote::bedrock` provider, includes your AWS credentials, and storage configurations.

    **Example AWS Bedrock YAML configuration**

    ```yaml
    version: 2
    distro_name: bedrock-sigv4-demo
    apis:
      - inference
      - models
    providers:
      inference:
        - provider_id: bedrock-inference
          provider_type: remote::bedrock
          config:
            # aws_bedrock_bearer_token intentionally omitted so OGX uses the AWS credential chain
            region_name: ${env.AWS_DEFAULT_REGION:=us-west-2}
            aws_role_arn: ${env.AWS_ROLE_ARN:=}
            aws_web_identity_token_file: ${env.AWS_WEB_IDENTITY_TOKEN_FILE:=}
            aws_role_session_name: ${env.AWS_ROLE_SESSION_NAME:=ogx-bedrock-demo}
            session_ttl: ${env.AWS_SESSION_TTL:=3600}
    
    storage:
      backends:
        kv_default:
          type: kv_sqlite
          db_path: ./.ogx/kvstore.db
        sql_default:
          type: sql_sqlite
          db_path: ./.ogx/sql_store.db
      stores:
        metadata:
          namespace: registry
          backend: kv_default
        inference:
          table_name: inference_store
          backend: sql_default
          max_write_queue_size: 10000
          num_writers: 4
        prompts:
          namespace: prompts
          backend: kv_default
    
    registered_resources:
      models:
        - metadata: {}
          model_id: openai.gpt-oss-20b-1:0
          provider_id: bedrock-inference
          provider_model_id: openai.gpt-oss-20b-1:0
          model_type: llm
    ```

4.  Start the OGX Server with the following command:

    ```terminal
    $ ogx run --port 8321 ./config.yaml
    ```

5.  Confirm the model is registered:

    ```terminal
    $ MODEL_ID=$(curl -s http://localhost:8321/v1/models | jq -r '.data[0].id // empty')
    test -n "$MODEL_ID" && echo "Using model: $MODEL_ID"
    ```


## Verification

1.  Check the request with a `curl` command:

    ```terminal
    $ curl -s -X POST "http://localhost:8321/v1/chat/completions" \
      -H "Content-Type: application/json" \
      -d "{
        \"model\": \"$MODEL_ID\",
        \"messages\": [{\"role\": \"user\", \"content\": \"Which planet do humans live on?\"}],
        \"stream\": false
      }" | jq -r '.choices[0].message.content'
    ```

2.  Check the request with the OpenAI Python client:

    ```python
    from openai import OpenAI
    
    client = OpenAI(
        base_url="http://localhost:8321/v1",
        api_key="ogx",
    )
    
    response = client.chat.completions.create(
        model="<model_id>",
        messages=[{"role": "user", "content": "Which planet do humans live on?"}],
        stream=False,
    )
    
    print(response.choices[0].message.content)
    ```

    where:

    `<model_id>`
    :   Specifies the model ID returned by the `/v1/models` endpoint.
