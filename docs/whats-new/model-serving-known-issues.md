---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model serving {#GUID-5efa1dc7-61b3-4e0e-a5bb-c5a413545ca8}

Model serving in Red Hat OpenShift AI 3.6 has the following known issues.

vLLM-Omni is not supported in FIPS-enabled environments
:   vLLM-Omni fails FIPS validation and is not supported on FIPS-enabled hosts or clusters.

Qwen3-TTS models can return overly long audio for single-word prompts
:   When a request sends a prompt that contains only one word, such as `Hello`, the `Qwen/Qwen3-TTS-12Hz-1.7B-CustomVoice` model can return audio that is longer than expected and that contains trailing white noise. In testing, the response contained about 10 seconds of additional audio compared with a multi-word prompt. The behavior also occurs with the upstream Qwen3-TTS implementation and is not specific to vLLM-Omni.

:   **Workaround:** use a prompt that contains more than one word. If a single-word prompt cannot be avoided, add a period after the word, for example `Hello.`
