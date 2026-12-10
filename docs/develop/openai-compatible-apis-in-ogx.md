---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# OpenAI-compatible API reference for OGX {#openai-compatible-apis-in-ogx}

OpenShift AI includes an OGX component that exposes OpenAI-compatible APIs. You can reuse existing OpenAI SDKs, tools, and workflows, without changing your client code, for RAG, inference, and embedding workloads.

This compatibility layer has the following capabilities:

-   **Standardized endpoints**: REST API paths align with OpenAI specifications.
-   **Schema parity:** Request and response fields follow OpenAI data structures.

!!! important
    When connecting OpenAI SDKs or third-party tools to OpenShift AI, you must update the client configuration to use your deployment’s OGX route as the `base_url`.

    When you use OpenAI-compatible SDKs, the `base_url`**must include the `/v1` path suffix** so that requests are routed to the OpenAI-compatible API surface exposed by OGX.

    When you use OpenAI SDKs or send raw HTTP requests to OGX, always include the `/v1` path suffix in the base URL.

    For example: [`http://ogx-service:8321/v1`](http://ogx-service:8321/v1)

    Using the service endpoint without `/v1` results in request failures.

These endpoints are exposed under the OpenAI compatibility layer and are distinct from the native OGX APIs.

!!! note
    On IBM Z and IBM LinuxONE \(`s390x`\), only the Models \(`/v1/models`\), Chat Completions \(`/v1/chat/completions`\), Completions \(`/v1/completions`\), and Responses \(`/v1/responses`\) APIs are supported.

## Supported OpenAI-compatible APIs in OpenShift AI {#_supported_openai_compatible_apis_in_openshift_ai .section}

Before running the following examples, ensure you have:

-   The OpenAI Python SDK installed: `pip install -q openai rich`
-   A configured client pointing to your OGX endpoint
-   Model IDs from your deployment \(see Models API section\)

```python
from openai import OpenAI
import rich

# We will be using an OGX server deployed in OpenShift AI.
# Once all pods associated to the OGXServer are running,
# create the base_url using the ogx service hostname (with /v1 at the end when using openai sdk)
base_url = "http://ogx-distribution-service.my-project.svc.cluster.local:8321/v1"

client = OpenAI(
    api_key="your-ogx-key",
    base_url=base_url
)
```

For more information, see [Deploy an OGX server](deploying-ogx-server.md).

**Models API** \* **Endpoint:**`/v1/models`. \* **Providers:** All model-serving back ends configured within OpenShift AI. \* **Support level:** Technology Preview.

The Models API lists and retrieves available model resources from the OGX deployment running on OpenShift AI. By using the Models API, you can enumerate models, view their capabilities, and verify deployment status through a standardized OpenAI-compatible interface.

Example code in Python:

```python
# List models available in the ogx server
models = client.models.list()
rich.print(models)

# Select the first LLM and first embedding model
model_id = next(m for m in models if m.custom_metadata["model_type"] == "llm").id
embedding_model_id = (
    em := next(m for m in models if m.custom_metadata["model_type"] == "embedding")
).id
embedding_dimension = em.custom_metadata["embedding_dimension"]
```

**Chat Completions API** \* **Endpoint:**`/v1/chat/completions`. \* **Providers:** All inference back ends deployed through OpenShift AI. \* **Support level:** Technology Preview.

The Chat Completions API enables conversational, message-based interactions with models served by OGX in OpenShift AI.

Example code in Python:

```python
# Test chat completion functionality with a simple question
response = client.chat.completions.create(
    model=model_id,
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "What is the capital of France?"},
    ],
    temperature=0,
)
# Optional verification check
assert len(response.choices) > 0, "No response after basic inference on ogx server"
content = response.choices[0].message.content
rich.print(content)
```

**Completions API** \* **Endpoint:**`/v1/completions`. \* **Providers:** All inference back ends managed by OpenShift AI. \* **Support level:** Technology Preview.

The Completions API supports single-turn text generation and prompt completion.

Example code in Python:

```python
# Test completion functionality with a simple question
response = client.completions.create(
    model=model_id,
    prompt="Answer with one word only: What is the capital of France?",
    max_tokens=64,
    temperature=0.1
)
# Optional verification check
assert len(response.choices) > 0, "No response after basic inference on ogx server"
content = response.choices[0].text
rich.print(content)
```

**Embeddings API** \* **Endpoint:**`/v1/embeddings`. \* **Providers:** All embedding models enabled in OpenShift AI.

The Embeddings API generates numerical embeddings for text or documents that can be used in downstream semantic search or RAG applications.

Example code in Python:

```python
# Create text embeddings
response = client.embeddings.create(
    input="Your text string goes here",
    model=embedding_model_id
)
embedding = response.data[0].embedding
rich.print(embedding[:5] + ["..."] + embedding[-5:])
```

**Files API** \* **Endpoint:**`/v1/files`. \* **Providers:** File system-based file storage provider for managing files and documents stored locally in your cluster. \* **Support level:** Technology Preview.

The Files API manages file uploads for use in embedding and retrieval workflows.

Example code in Python:

```python
import requests
from rich import print
from rich.rule import Rule
import time

# -----------------------------
# Download the PDF from url
# -----------------------------
print(Rule("[bold cyan]Downloading PDF[/bold cyan]"))

# We'll use IBM 2025-Q4 report to test RAG, as models don't have that info
pdf_url = "https://www.ibm.com/downloads/documents/us-en/1550f7eea8c0ded6"
filename = "ibm-Q4-2025-4q25-press-release.pdf"
title = "IBM-4Q25-Earnings-Press-Release"

print("📥 Fetching PDF from URL...")
response = requests.get(pdf_url)
response.raise_for_status()
print("✅ PDF fetched successfully")

print(f"💾 Saving PDF as [bold]{filename}[/bold]...")
with open(filename, "wb") as f:
    f.write(response.content)
print(f"✅ Downloaded and saved: [green]{filename}[/green]")

# -----------------------------
# Upload the PDF
# -----------------------------
print(Rule("[bold cyan]Uploading File[/bold cyan]"))

print("☁️ Uploading file to Files API...")
with open(filename, "rb") as f:
    file_info = client.files.create(
        file=(filename, f),
        purpose="assistants"
    )

print("✅ File uploaded successfully")
print(file_info)

# -----------------------------
# Create vector store
# -----------------------------
print(Rule("[bold cyan]Creating Vector Store[/bold cyan]"))

provider_id = "milvus-remote"

print("🧠 Creating vector store with Milvus provider...")
vector_store = client.vector_stores.create(
    name="test_vector_store",
    extra_body={
        "embedding_model": embedding_model_id,
        "embedding_dimension": embedding_dimension,
        "provider_id": provider_id,
    },
)

print("✅ Vector store created")
print(vector_store)

# -----------------------------
# Add file to vector store
# -----------------------------
print(Rule("[bold cyan]Indexing File[/bold cyan]"))

print("📎 Adding uploaded file to vector store...")
vector_store_file = client.vector_stores.files.create(
    vector_store_id=vector_store.id,
    file_id=file_info.id,
    chunking_strategy={
        "type": "static",
        "static": {
            "max_chunk_size_tokens": 700,
            "chunk_overlap_tokens": 100,
        }
    },
    attributes={
        "title": title,
    },
)

print("✅ File added to vector store")
print(vector_store_file)

# -----------------------------
# Verify file is completed
# -----------------------------
print(Rule("[bold cyan]Waiting until file status is complete[/bold cyan]"))


# Wait for file processing to complete
print("Waiting for file processing to complete...")
max_wait_time = 300  # 5 minutes
start_time = time.time()

while time.time() - start_time < max_wait_time:
    files = client.vector_stores.files.list(vector_store_id=vector_store.id)
    if files.data:
        file_status = files.data[0].status
        print(f"File status: {file_status}")
        if file_status == "completed":
            print("✅ File processing completed!")
            break
        elif file_status == "failed":
            print("✗ File processing failed!")
            break
    time.sleep(5)
else:
    print("⚠ Timeout waiting for file processing")

# Verify file is completed
files = client.vector_stores.files.list(vector_store_id=vector_store.id)
if files.data:
    print(f"\nFinal file status: {files.data[0].status}")
    print(f"File details: {files.data[0]}")
else:
    print("No files found in vector store")

print(Rule("[bold green]All tasks completed successfully ✔[/bold green]"))
```

**Vector Stores API** \* **Endpoint:**`/v1/vector_stores`. \* **Providers:** Remote vector store providers configured in OpenShift AI. \* **Support level:** Technology Preview.

The Vector Stores API manages the creation, configuration, and lifecycle of vector store resources in OGX. Through this API, you can create new vector stores, list existing ones, delete unused stores, and query their metadata, all using OpenAI-compatible request and response formats.

**Vector Store Files API** \* **Endpoint:**`/v1/vector_stores/{vector_store_id}/files`. \* **Providers:** Local inline provider configured for file storage and retrieval. \* **Support level:** Developer Preview.

The Vector Store Files API implements the OpenAI Vector Store Files interface and manages the association between document files and vector stores used for RAG workflows.

**Responses API** \* **Endpoint:**`/v1/responses`. \* **Providers:** All agents, inference, and vector providers configured in OpenShift AI. \* **Support level:** Generally Available

The Responses API generates model outputs by combining inference, file search, and tool-calling capabilities through a single OpenAI-compatible endpoint. It is particularly useful for retrieval-augmented generation \(RAG\) workflows that rely on the `file_search` tool to retrieve context from vector stores.

Example code in Python:

```python
from rich import print
from rich.table import Table

system_instructions = """You are a financial document analysis assistant specialized in quarterly earnings reports, annual filings, press releases, and earnings call transcripts.
You are designed to answer questions in a concise and professional manner.
Answer questions strictly using only the provided documents.
Base every answer strictly on the retrieved document content and cite the relevant section or excerpt ID.
Do not use outside knowledge.
Do not guess, infer missing data, or fabricate numbers.
If the answer is not found in the retrieved content, reply: "I couldn't find relevant information in the available files or my own knowledge."
Be concise, precise, and factual."""

examples = [
     {
        "input_query": "What do you know about IBM earnings in Q4, 2025?  Summarize in one sentence",
        "expected_answer": "IBM reported strong fourth-quarter results with revenue rising 12% to $19.7 billion, driven by double-digit growth in its Software and Infrastructure segments and a generative AI book of business that has now surpassed $12.5 billion"
    },
    {
        "input_query": "What was the total value of IBM's generative AI book of business as reported in the fourth quarter of 2025?",
        "expected_answer": "IBM reported that its generative AI book of business now stands at more than $12.5 billion."
    },
    {
        "input_query": "What was IBM's reported free cash flow for the full year of 2025?",
        "expected_answer": (
            "IBM reported a full-year free cash flow of $14.7 billion, which was an increase of $2.0 billion year-over-year"
        )
    },
    {
        "input_query": "How did the Software segment perform in terms of revenue during the fourth quarter of 2025?",
        "expected_answer": (
            "The Software segment generated $9.0 billion in revenue, representing an increase of 14 percent (or 11 percent at constant currency)"
        )
    },
]

# Use the Responses API to create a results table comparing not using vs using
# the vector_store
table = Table(
    title="Answer Comparison (With vs Without Vector Store)",
    show_lines=True,
)

table.add_column("Question", style="cyan", no_wrap=False)
table.add_column("Expected Answer", style="magenta", no_wrap=False)
table.add_column("Answer (No Vector Store)", style="yellow", no_wrap=False)
table.add_column("Answer (With Vector Store)", style="green", no_wrap=False)

for example in examples:
    question = example["input_query"]
    expected_answer = example["expected_answer"]

    # Ask question without vector_store
    response_no_vs = client.responses.create(
        model=model_id,
        input=question,
        instructions=system_instructions,
    )
    answer_no_vs = response_no_vs.output_text.strip()

    # Ask question with vector_store
    response_vs = client.responses.create(
        model=model_id,
        input=question,
        instructions=system_instructions,
        tools=[
            {
                "type": "file_search",
                "vector_store_ids": [vector_store.id],
            }
        ],
    )
    answer_vs = response_vs.output_text.strip()

    table.add_row(
        question,
        expected_answer,
        answer_no_vs,
        answer_vs,
    )

# The table will take a while to be printed, as multiple queries to the responses API will be done
print(table)
```

**Conversations API** \* **Endpoint:**`/v1/conversations`. \* **Providers:** All agents and inference providers configured in OpenShift AI. \* **Support level:** Technology Preview.

The Conversations API enables multi-turn, context-aware chats by managing server-side conversation state. Instead of manually passing `previous_response_id` between Responses API calls, you can create a conversation that automatically accumulates message history across multiple turns. This simplifies building AI applications where each turn in the conversation can reference context from all previous turns.

The Conversations API provides the following operations:

-   **Create a conversation:**`POST /v1/conversations` - Creates a new conversation container with optional metadata.
-   **Retrieve a conversation:**`GET /v1/conversations/{id}` - Retrieves a conversation by ID.
-   **Update a conversation:**`POST /v1/conversations/{id}` - Updates a conversation’s metadata.
-   **Delete a conversation:**`DELETE /v1/conversations/{id}` - Removes a conversation and its history.
-   **Create conversation items:**`POST /v1/conversations/{id}/items` - Adds items to a conversation.
-   **List conversation items:**`GET /v1/conversations/{id}/items` - Retrieves all messages stored in a conversation.
-   **Retrieve a conversation item:**`GET /v1/conversations/{id}/items/{item_id}` - Retrieves a specific item.
-   **Delete a conversation item:**`DELETE /v1/conversations/{id}/items/{item_id}` - Removes an item from a conversation.

To use a conversation with the Responses API, pass the `conversation` parameter instead of `previous_response_id` when calling `/v1/responses`.

Example code in Python:

```python
model_id = "your-model-id"

# Step 1: Create a conversation
conversation = client.conversations.create(
    metadata={"topic": "pet-care", "user": "demo-user"}
)
conversation_id = conversation.id

# Step 2: Send messages using the Responses API with conversation_id
# Turn 1
response1 = client.responses.create(
    model=model_id,
    input="I have a rabbit. What is its living quarters called?",
    conversation=conversation_id,
    store=True,  # Persist each response as a conversation item
    instructions="You are a helpful assistant. Keep responses brief.",
)
print(response1.output_text)

# Turn 2: The response can use context from Turn 1
response2 = client.responses.create(
    model=model_id,
    input="I also have a dog. What are its living quarters called?",
    conversation=conversation_id,
    store=True,
)
print(response2.output_text)

# Turn 3: The response can use context from previous turns
response3 = client.responses.create(
    model=model_id,
    input="List the living quarters I need for all my pets.",
    conversation=conversation_id,
    store=True,
)
print(response3.output_text)

# Step 3: List all messages in the conversation
items = client.conversations.items.list(conversation_id, order="asc")
for item in items.data:
    print(f"{item.role}: {item.content}")

# Step 4: Clean up
client.conversations.delete(conversation_id)
```

!!! note
    The Conversations API is a Technology Preview feature in OpenShift AI. While functional and suitable for evaluation, some endpoints and parameters might change in future releases. This API is not recommended for production use.

## Additional resources

-   [OpenAI API compatibility in OGX](https://ogx-ai.github.io/docs/api-openai)
