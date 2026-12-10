---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# RAG settings {#understanding-rag-settings}

When you upload a document for retrieval augmented generation \(RAG\), you can configure the following settings to optimize how the text is processed.

<table>
<tbody>
<tr><td><b>Maximum chunk length</b></td><td><p>The maximum word count for each text section ("chunk") created from your uploaded files.</p><ul><li><p><b>Smaller chunks</b> are recommended for precise data retrieval.</p></li><li><p><b>Larger chunks</b> are recommended for tasks requiring broader context, such as summarization.</p></li></ul></td></tr>
<tr><td><b>Chunk overlap</b></td><td><p>The number of words from the end of one text section (chunk) that are repeated at the start of the next one. This overlap helps maintain continuous context across chunks, improving model responses.</p><p>For example, the following sentence is chunked differently depending on the chunk overlap: "Chunk overlap can improve the quality of model responses."</p><p><b>Maximum chunk length = 4, Chunk overlap = 1</b></p><pre><code>Chunk overlap can improve&#10;improve the quality of&#10;of model responses.</code></pre><p><b>Maximum chunk length = 4, Chunk overlap = 0</b></p><pre><code>Chunk overlap can improve&#10;the quality of model&#10;responses.</code></pre></td></tr>
<tr><td><b>Delimiter</b></td><td><p>A character or string that specifies where a text chunk should end. This helps define text boundaries alongside maximum chunk length and overlap, ensuring sentences or paragraphs remain intact.</p><p>Examples of delimiters:</p><ul><li><p><code>.</code> (period): splits at sentence boundaries</p></li><li><p><code>\n</code> (newline): splits at paragraph boundaries</p></li><li><p><code>;</code> (semicolon): splits at clause boundaries</p><p>For example, the following sentence is split as follows depending on the delimiter: "This is the first sentence. This is the second sentence."</p><p><b>Maximum chunk length = 4 , Chunk overlap = 0</b></p><pre><code>This is the first sentence. This is the second sentence.</code></pre><p><b>Maximum chunk length = 4 , Chunk overlap = 0, Delimiter = 0</b></p><pre><code>This is the first sentence.&#10;This is the second sentence.</code></pre></li></ul></td></tr>
</tbody>
</table>
