---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Evaluate AutoRAG results {#evaluating-autorag-results}

Compare evaluation scores, configuration details, and sample answers to select a RAG pattern that meets your application’s needs.

## Prerequisites

-   An AutoRAG optimization run in your project has completed successfully.

## Procedure

1.  In the OpenShift AI dashboard, click **Gen AI studio** → **AutoRAG**, select your project, and open the completed run.

2.  Review the leaderboard, which ranks patterns by the optimization metric. Patterns use lettered names such as **Pattern A** and **Pattern B**.

    Compare the selected metric with other available scores. For example, if an answer scores well for correctness but poorly for faithfulness, check whether the retrieved documents support it. See [AutoRAG evaluation metrics](autorag-evaluation-metrics.md).

3.  Open a pattern’s actions menu and select **View details**.

4.  Review the pattern’s model, chunking, retrieval, and generation configuration together with the evaluation scores. Where confidence intervals are available, consider them alongside the mean score.

5.  Open **Sample Q&amp;A** and compare generated answers with your expected answers. Examine questions that matter to your application, including examples with low scores.

    Check whether the answers are correct, supported by the retrieved information, and sufficiently complete. Review several patterns when their scores are similar.

6.  Optional: Select **Try this pattern** to ask additional questions in the dashboard. Keep the run’s MaaS and vector-database connections available while testing.

    Use this test to examine responses beyond the evaluation questions. Treat the test conversation as temporary; save any questions you want to include in a future evaluation file.

    If the vector database is reachable only through an external LoadBalancer endpoint and requires additional network or CA configuration, see [Configure external vector database access for AutoRAG testing](configure-autorag-playground-external-vector-db.md).

7.  Record the selected pattern’s name and the run that produced it so that you can use the same pattern for indexing and inference.


## Verification

You have selected a pattern based on its evaluation scores and representative answers.

## Next steps

-   [Index documents for an AutoRAG pattern](index-documents-for-autorag.md)
-   [Ask questions with an AutoRAG inference notebook](running-rag-pattern.md)
-   [Download an AutoRAG starter kit](download-autorag-starter-kit.md)
