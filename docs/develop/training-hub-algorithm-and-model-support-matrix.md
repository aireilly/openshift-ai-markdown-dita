---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Training Hub algorithm and model support matrix {#training-hub-algorithm-and-model-support-matrix}

To simplify tuning for enterprise customers, Training Hub supports multiple backends and exposes a unified API surface to access the latest training algorithms from different backends.

The following table lists Training Hub algorithm and model support matrix.

**Training Hub algorithm and model support matrix**

<table>
<tbody>
<tr><td><p><b>Algorithm</b></p></td><td><p><b>Backend</b></p></td><td><p><b>Supported Model Architectures</b></p></td></tr>
<tr><td><p>Supervised Fine-tuning (SFT)</p></td><td><p>instructlab.training</p></td><td><p>GPTOssForCausalLM (GPT OSS 20B/120B)</p><p>LlamaForCausalLM (Llama 3 Models)</p><p>Qwen2ForCausalLM (Qwen 2.5 models)</p><p>Qwen3ForCausalLM (Qwen 3 models)</p><p>GraniteForCausalLM (Granite 3 models)</p><p>GraniteMoeHybridForCausalLM (Granite 4 models)</p><p>Phi3ForCausalLM (Phi 3 and 4 models)</p><p>MistralForCausalLM (Mistral models)</p></td></tr>
<tr><td><p>Orthogonal Subspace Fine-tuning (OSFT)</p></td><td><p>mini-trainer</p></td><td><p>Same as SFT</p></td></tr>
<tr><td><p>Low-Rank Adaptation (LoRA) /Quantized Low-Rank Adaptation (QLoRA)</p></td><td><p>Unsloth</p></td><td><p>GPTOssForCausalLM (GPT OSS 20B/120B) (QLoRA ONLY)</p><p>LlamaForCausalLM (Llama 3 Models)</p><p>Qwen2ForCausalLM (Qwen 2.5 models)</p><p>Qwen3ForCausalLM (Qwen 3 models)</p><p>GraniteForCausalLM (Granite 3 models)</p><p>GraniteMoeHybridForCausalLM (Granite 4 models)</p><p>MistralForCausalLM (Mistral models)</p></td></tr>
</tbody>
</table>

**NOTE:** If you experience an issue with the model classes listed for OSFT with `use_liger=True`, try setting `use_liger=False`. Liger kernels are supported for most model architectures, but some newer architectures might experience errors or instability if not fully supported. For up-to-date support information, see the Liger-Kernel GitHub repository.

## Additional resources

-   [Liger-Kernel GitHub repository](https://github.com/linkedin/Liger-Kernel)
