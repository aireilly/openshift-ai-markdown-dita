---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Best practices for MaaS {#maas-best-practices}

As a OpenShift AI user, follow these recommendations to effectively and securely use Models-as-a-Service \(MaaS\).

## API key security {#_api_key_security .section}

-   Never commit API keys to version control. Store API keys in environment variables, Kubernetes secrets, or secret management systems such as HashiCorp Vault.
-   Use descriptive names for API keys. Create separate keys for different applications or purposes such as `production-chatbot`, `dev-testing`, or `notebook-experiments` to track usage and simplify revocation.
-   Rotate API keys periodically. Generate new keys regularly and revoke old ones, especially for long-lived keys used in production applications.
-   Revoke compromised keys immediately. If an API key is exposed or no longer needed, revoke it through the dashboard to prevent unauthorized access.
-   Set appropriate expiration dates. Use shorter expiration periods for development and testing, and coordinate with your team for production key rotation schedules.

## Quota management {#_quota_management .section}

-   Monitor your subscription limits. Check your subscription quotas in the dashboard to understand your available token limits and avoid unexpected quota exhaustion.
-   Check rate limit headers in responses. Review the `X-RateLimit-Remaining` header in API responses to track your usage against subscription limits in real time.
-   Plan for quota exhaustion. Implement graceful error handling when quotas are depleted, such as queuing requests or displaying user-friendly messages.
-   Choose subscriptions wisely. If you belong to multiple subscriptions with access to the same model, select the appropriate subscription for your use case when creating API keys or testing in the playground.

## Token optimization {#_token_optimization .section}

-   Set reasonable `max_tokens` values. Request only as many tokens as you need for your use case. Avoid setting excessively high limits that waste quota.
-   Optimize prompts for efficiency. Shorter, more focused prompts often produce better results while consuming fewer tokens than verbose or repetitive prompts.
-   Use system prompts effectively. Configure consistent model behavior through system prompts rather than repeating instructions in every user message.
-   Avoid redundant context. Send only the conversation history that the model needs to respond to the current request.
-   Test prompts before deploying. Use the playground to refine prompts and verify token consumption before implementing them in production code.

## Performance and reliability {#_performance_and_reliability .section}

-   Implement retry logic with exponential backoff. Handle rate limit errors \(HTTP 429\) and temporary failures gracefully by retrying requests with increasing delays.
-   Cache responses when appropriate. If you make identical requests repeatedly, cache the results to reduce token consumption and improve response time.
-   Use streaming for interactive applications. Enable streaming responses to provide faster time-to-first-token and better user experience for chat-based applications.
-   Handle errors gracefully. Implement proper error handling for rate limits, quota exhaustion, network errors, and model timeouts.

## Testing and development {#_testing_and_development .section}

-   Test in the playground first. Use the playground to validate model responses, compare models, and experiment with parameters before writing code.
-   Export playground configurations. Use the playground’s code export feature to generate starter code templates with your tested prompts and parameters.
-   Use temporary API keys for development. Generate short-lived API keys for testing and experimentation to minimize security risk if keys are accidentally exposed.
-   Validate model responses. Implement response validation in your application to ensure the model’s output meets your requirements and handles edge cases.
-   Test with multiple models. If multiple models are available in your subscription, test different models to find the best balance of response quality, speed, and token consumption for your use case.

## Multi-subscription usage {#_multi_subscription_usage .section}

-   Understand subscription priorities. If you belong to multiple subscriptions with access to the same model, the subscription with the highest priority level is used by default for API requests.
-   Select subscriptions explicitly when needed. When creating API keys or testing in the playground, explicitly choose which subscription to use rather than relying on automatic priority-based selection.
-   Separate development and production usage. If possible, use different subscriptions for development, testing, and production to isolate quota consumption and costs.
-   Track your usage per subscription. Monitor your token consumption separately for each subscription you belong to, especially if subscriptions have different usage policies or billing.

## Endpoint selection {#_endpoint_selection .section}

-   Use body-based routing for new applications and SDK integrations. The standard `/v1/chat/completions` endpoint enables drop-in compatibility with OpenAI-compatible clients, requiring no custom URL paths or client-side modifications.
-   Use path-based routing only for backwards compatibility with existing integrations that already use per-model URL paths.
-   When using body-based routing with the Python `openai` SDK, set `base_url` to `https://<maas-gateway-url>/v1`. The SDK automatically appends the correct endpoint path.
-   The model name specified in the request body must match a model name returned by the `/v1/models` endpoint. Aliases and short names are not supported.

## Production deployment {#_production_deployment .section}

-   Use descriptive API key names. Create separate API keys for each production application or service to support usage tracking and selective revocation.
-   Implement monitoring and logging. Log API requests and responses \(excluding sensitive data\) to support debugging, usage analysis, and compliance requirements.
-   Set up alerting for quota limits. Monitor your subscription quota consumption and alert your team when approaching limits to avoid service disruptions.
-   Coordinate with administrators. If your usage patterns change or you need higher quotas, contact your administrator to request subscription adjustments.

## Additional resources

-   [View subscription limits](../develop/view-maas-subscription-limits.md)
-   [Create API keys](../develop/create-user-api-key.md)
-   [Make API calls to Models-as-a-Service \(MaaS\) models](../develop/make-api-calls-to-maas-models.md)
-   [Experimenting with models in the gen AI playground](../develop/rhoai-3-use-the-gen-ai-playground.md)
