---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot multimodal prefix cache routing {#troubleshoot-multimodal-cache-routing}

Diagnose and resolve the most common issues when using multimodal-aware prefix cache routing.

## Zero multimodal cache hits for repeated images {#zero-multimodal-cache-hits-for-repeated-images .section}

**Symptoms**: The multimodal predicted prefix-cache hit rate reads 0% even though your application submits the same image, audio clip, or video frame repeatedly.

**Causes**:

-   The backend model server is not including multimodal content hashes \(`extra_keys`\) in its KV-cache events, so `prefix-cache-scorer` has no multimodal block to match
-   The request does not use a valid OpenAI-compatible media content part: `image_url` or `input_image` for images, `audio_url` or `input_audio` for audio, or `video_url` for video
-   Your vLLM backend version does not support multimodal prefix caching

**Resolution**:

1.  Check backend logs for multimodal block hash computation to confirm the model server reports multimodal blocks in its KV events.
2.  Confirm the request uses a valid OpenAI-compatible media content part: `image_url` or `input_image` for images, `audio_url` or `input_audio` for audio, or `video_url` for video.
3.  Confirm your vLLM backend version supports multimodal prefix caching.

## 413 Request Entity Too Large errors for inline images {#413-request-entity-too-large-errors-for-inline-images .section}

**Symptoms**: Requests with inline base64-encoded media are rejected with an HTTP 413 status at the Envoy filter chain in front of the llm-d data plane.

**Causes**: The body-size limit on the Envoy filter chain is too low for the base64-encoded media size, which runs about 33% larger than the original binary.

**Resolution**: Calculate the required body size as media size × 1.33, plus a buffer for message overhead, and update the Envoy filter chain's body-size limit accordingly, as described in [LLMInferenceService CR for multimodal-aware prefix cache routing](../deploy/multimodal-cache-routing-reference.dita) \(This `LLMInferenceService` custom resource \(CR\) enables prefix cache-aware routing, including multimodal-aware prefix cache routing \(Technology Preview\), to route requests with similar prompt prefixes—including shared images, audio, or video—to replicas holding matching KV cache entries, reducing TTFT latency.\). Alternatively, use URL-referenced media instead of inline base64 to avoid the body-size limit, where your environment allows outbound fetches.

## Low cache hit rate under high load {#low-cache-hit-rate-under-high-load .section}

**Symptoms**: The multimodal predicted prefix-cache hit rate drops below 50% when request queue depth increases, even though the same content is still being repeated.

**Causes**: A cache-optimal pod's queue depth is higher than the other candidates, so `queue-scorer` gives it a lower score. The scorer weights are unchanged; the higher load score offsets the cache-affinity score.

**Resolution**: Compare queue depth on the cache-optimal pods against the other candidates. Treat this as expected behavior: the scheduler is trading cache affinity for load balance. Scale the fleet to reduce average queue depth, or increase the `prefix-cache-scorer` weight, accepting more load concentration on cache-optimal pods.

## Mixed fleet routing all requests to the same pods {#mixed-fleet-routing-all-requests-to-the-same-pods .section}

**Symptoms**: Pods that have not yet cached a piece of multimodal content remain idle while cache-optimal pods are overloaded in a mixed fleet.

**Causes**: Requests contain a text prefix in addition to multimodal content, and cache affinity scoring on that text prefix is also favoring the pods that already hold it.

**Resolution**: Check whether the affected requests include a repeated text prefix alongside the multimodal content. Submit pure text-only requests and confirm they route correctly across the fleet. If your workload is predominantly multimodal, consider deploying a uniform fleet of pods that all serve the same multimodal content.
