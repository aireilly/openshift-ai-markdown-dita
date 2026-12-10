---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare evaluation data for AutoRAG {#preparing-test-data-for-autorag}

Create a JSON file of representative questions, expected answers, and source-document keys. AutoRAG uses this evaluation data to compare the quality of candidate RAG patterns.

## Prerequisites

-   You have selected your source documents and know their S3 object keys.

## Procedure

1.  Write questions that represent the tasks your users need to complete. Cover the important topics and include questions that require information from more than one passage where appropriate.

    An optimization run uses up to 25 evaluation questions, selected by sampling if the file contains more.

2.  For each question, provide one or more acceptable answers grounded in your source documents.

3.  For each answer, identify the complete S3 object keys of the supporting documents. Include folder prefixes, for example, `documents/policies.pdf`.

4.  Create a JSON array with one object for each question, using the following structure:

    ```json
    [
      {
        "question": "How long do I have to return an item?",
        "correct_answers": [
          "You can return an item within 30 days of purchase."
        ],
        "correct_answer_document_keys": [
          "documents/policies.pdf",
          "documents/faq.md"
        ]
      },
      {
        "question": "How do I reset my password?",
        "correct_answers": [
          "Open Settings and select Reset Password."
        ],
        "correct_answer_document_keys": [
          "documents/user-guide.pdf"
        ]
      }
    ]
    ```

    Use `question` for the question text, `correct_answers` for acceptable answers, and `correct_answer_document_keys` for the supporting S3 object keys.

5.  Save the file with the `.json` extension.

6.  Upload it to an S3-compatible bucket accessible from the project, or keep it locally to upload during run configuration.

    The **Evaluation data template** dialog in the run configuration also provides a downloadable JSON template.


## Verification

-   The file is valid JSON, and every entry contains the three fields shown in the example.
-   Each supporting object key matches a document included in the optimization input.
-   The questions and expected answers represent the intended use case and language.

## Next steps

-   [Create an AutoRAG optimization run](creating-autorag-optimization-run.md)

## Additional resources

-   [AutoRAG evaluation metrics](autorag-evaluation-metrics.md)
