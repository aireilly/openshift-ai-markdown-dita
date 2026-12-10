---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model-access symptoms and checks {#troubleshoot-ai-grid-model-access}

Classify a model-access problem by symptom, then check grid readiness, publication, MaaS access, and local serving in that order.

A model-access failure looks the same to the application whichever layer caused it: the request does not reach a model. The four layers fail independently, so check them in order and stop at the first one that is broken. Each layer has its own diagnostic signal, and none of them reports on the others.

## Check the layers in order {#classify_the_problem .section}

1.  **Grid readiness.** Check `AIGridReady`. It reports grid component readiness only: not publication, not entitlement, not model health.
2.  **Publication.** Confirm that an `InferenceProvider` resource exists for the model service, and inspect the Warning event on the source `LLMInferenceService` if it does not. See Troubleshoot grid and publication failures in Related information.
3.  **MaaS access.** Publication does not add a model to the MaaS Portal or grant access to it. Confirm the subscription includes the model, that the user's token carries the subscribed group, and that the authorization policy allows that group to reach that model.
4.  **Destination eligibility.** A request is routed only to a site that serves the requested logical model, is permitted by the configured geographic policy, is healthy, and has authenticated connectivity. If no site meets all four conditions, the application receives a "service unavailable" response.
5.  **Local serving.** If a site is eligible but the model is not answering, use the model-serving diagnostics for that site. Grid signals do not report local inference health.

## Check by symptom {#check_by_symptom .section}

**Checks by symptom**

| Symptom | What to check |
|---|---|
| The request returns unavailable. | Check grid readiness and publication first, then review the configured entry endpoint. See [Troubleshoot grid and publication failures](ai-grid-foundation-and-enrollment-failures_3-6.md). |
| The preferred site is not serving, or a request is served by a different site. | This is expected when another destination is eligible: routing moves to the next eligible destination instead of returning an error. Check the eligibility conditions for the destination you expected — model availability, geographic policy, health, and authenticated connectivity. |
| A destination authentication or trust check fails. | Inspect the Warning event on the source `LLMInferenceService` and follow the credential configuration documented for your version. See [Troubleshoot grid and publication failures](ai-grid-foundation-and-enrollment-failures_3-6.md). |
| The model is not listed, or access is denied. | Check the subscription, the user's group membership, the authorization policy, and the application's API key. A site does not grant access the organization or user does not already have. See [Troubleshoot authentication and entitlement failures](ai-grid-authentication-and-entitlement-failures_3-6.md). |
| Requests fail after a site is removed. | Confirm the entry endpoint still has an eligible destination. Before you remove a site, drain it and identify the applications that used it. |

## Additional resources

-   [Troubleshoot grid and publication failures](ai-grid-foundation-and-enrollment-failures_3-6.md)
-   [Troubleshoot authentication and entitlement failures](ai-grid-authentication-and-entitlement-failures_3-6.md)
