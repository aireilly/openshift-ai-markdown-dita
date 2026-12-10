---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Serve a verifier model with a trained draft model {#serve-a-verifier-model-with-a-trained-draft-model}

Serve the verifier model and its trained draft checkpoint together through one inference endpoint, and find the supported serving guidance for Red Hat OpenShift AI.

## What serving together means {.section}

Serving makes the verifier model and the trained draft model available together through one inference endpoint.

## Supported serving path {.section}

For general model-serving guidance, use the deploy-models documentation for general deployment guidance. The AI Examples serving guide provides the verifier-and-draft configuration used in this tutorial.

## Governed access {.section}

To publish served models with governed access, use Models-as-a-Service. That documentation covers subscription, authentication, and token-limit configuration.

## Serving examples {.section}

The AI Examples serving guide provides a template for serving a verifier model with a trained draft checkpoint in vLLM. The template includes configuration, endpoint testing, and cleanup instructions.

!!! note
    The AI Examples serving template is an example and is not an officially supported deployment procedure.

<related-links>
&#10;    <link href="verify-trained-draft-model-checkpoints.md" format="markdown">&#10;      <linktext>Verify trained draft model checkpoints</linktext>&#10;    </link>&#10;    <link href="evaluate-a-trained-draft-model.md" format="markdown">&#10;      <linktext>Evaluate a trained draft model</linktext>&#10;    </link>&#10;    <link href="choose-a-draft-model-training-path.md" format="markdown">&#10;      <linktext>Choose a draft model training path</linktext>&#10;    </link>&#10;    <link keyref="rhoai-deploying-models">&#10;      <linktext>Deploying models</linktext>&#10;    </link>&#10;    <link keyref="rhoai-maas">&#10;      <linktext>Deploy and manage Models-as-a-Service</linktext>&#10;    </link>&#10;    <link keyref="ai-examples-serving">&#10;      <linktext>AI Examples serving guide</linktext>&#10;    </link>&#10;  
</related-links>
