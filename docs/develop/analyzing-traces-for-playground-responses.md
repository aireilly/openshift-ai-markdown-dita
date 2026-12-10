---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Analyze traces for playground responses {#analyzing-traces-for-playground-responses}

You can view the distributed trace for any chat response in the Gen AI Studio playground. Each trace shows the full call tree of the inference request, including timing data for each span, so that you can diagnose slow responses, inspect guardrail decisions, and understand the flow of your request through the inference pipeline.

## Prerequisites

-   Your cluster administrator has enabled the platform observability stack and the `genAiTracing` feature flag. For more information, see [Enabling the observability stack](../observe/enabling-the-observability-stack.md).
-   Your cluster administrator has enabled the MLflow Operator component. For more information, see [Enable the MLflow Operator component](enabling-mlflow-component.md).
-   You have configured a playground for your project with tracing enabled. For more information, see [Configure a playground for your project](configuring-a-playground-for-your-project.md).

## About this task

!!! important
    Playground tracing is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  Send a chat message in the playground.

    Inline performance metrics appear beneath the response in a collapsible section, showing values such as response latency, token count, and time to first token.

2.  Locate the **View trace** button on the assistant response.

3.  Click **View trace**.

    The trace opens in MLflow in a new browser tab, showing the trace for that chat message.

4.  In the MLflow trace viewer, navigate the span tree to inspect the parent-child relationships between spans.

    A typical trace includes the following span types:

    -   A root span representing the overall chat request.
    -   If guardrails are enabled, child spans for guardrail moderation checks.
    -   Child spans from the OGX inference server for model inference operations.
5.  Click a span in the tree to view its inputs and outputs.

    Span attributes include the messages sent to the model, the model response content, and the span type, such as `CHAIN` for the root request or `GUARDRAIL` for moderation checks.

6.  Review the timeline view to analyze latency across the request lifecycle.

    The timeline shows the duration of each span relative to the total request time, helping you identify which component contributes most to the overall response latency.


## Verification

-   The MLflow trace viewer displays a complete span tree with timing data for the selected chat response.
-   The root span shows the service name `gen-ai-bff` for the dashboard server.
-   Span attributes include `mlflow.spanInputs` and `mlflow.spanOutputs`.
-   If guardrails were enabled, the span tree includes `GUARDRAIL` child spans for moderation checks.

## Troubleshooting {.section .tasktroubleshooting}

If the **View trace** button does not appear on a response:

-   Verify that the platform observability stack is running. The `data-science-collector-collector` pod must be running in the `redhat-ods-monitoring` namespace.
-   Verify that the MLflow Operator component is enabled and an MLflow instance is running in the project namespace.
-   If the trace link opens but MLflow displays an error, verify that the trace data has been fully collected and stored.
