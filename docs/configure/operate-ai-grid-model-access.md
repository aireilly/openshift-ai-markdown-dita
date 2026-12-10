---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Review readiness and publication status {#operate-ai-grid-model-access}

Check grid readiness and publication in OpenShift AI, monitoring data in the provider console, MaaS access in the MaaS Portal, and model health at each site.

No single status establishes that model access works end to end. Five signals answer five different questions, and a healthy answer to one says nothing about the others.

**Signals for model access**

| Signal | Answers | Where to check |
|---|---|---|
| `AIGridReady` | Are the grid components ready on this cluster? | Cluster status conditions |
| `InferenceProvider` | Is the model deployment published to the intended sites? | Custom resource in the namespace that contains the model service |
| Gateway health | Are gateways reporting, and can routing read current load? | Provider console, **Monitoring** &gt; **Cluster** |
| MaaS access | Is the organization entitled to the model, and does the user's group match? | MaaS Portal, **Model Access** |
| Local serving | Is the model answering requests at the site that serves them? | The site's model-serving diagnostics |

Use the provider console's **Cluster** dashboard to find a site or service that stopped reporting before you investigate individual requests. When the hub collects usage logs, the **Usage** dashboard shows consumption by organization; records can be delayed or missing and are not billing or chargeback data. Use the MaaS Portal for organization-scoped usage.

Grid readiness and routing metrics do not replace local inference diagnostics. For deployment health and inference behavior, use OpenShift monitoring and the model-serving tools for the site.

## Additional resources

-   [Monitor fleet health and usage](monitor-ai-grid-fleet-and-model-usage.md)
-   [Model-access symptoms and checks](troubleshoot-ai-grid-model-access.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
