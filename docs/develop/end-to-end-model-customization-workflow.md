---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# End-to-end model customization workflow {#end-to-end-model-customization-workflow}

You can implement end-to-end workflows by using notebooks and the Kubeflow Trainer for distributed training or by using AI pipelines.

-   **Notebook workflow examples**

    For a comprehensive notebook tutorial that demonstrates an AI/ML workflow, see the *Knowledge Tuning example* on the Red Hat AI examples site.

    The Knowledge Tuning tutorial is a curated collection of Jupyter notebooks that includes examples of using Docling to process data, Training Hub to fine-tune a model on that data, and KServe to deploy the final model for a Question and Answer application.

-   **Kubeflow Pipeline example**

    The *Kubeflow Pipeline example* shows how to use Kubeflow pipelines to automate the steps in the Knowledge Training example. By using pipelines, you can run long training jobs or retrain your models on a schedule without having to manually run them in a notebook.

-   **AI pipeline example**

    You can run an end-to-end model customization workflow by using a fine-tuning AI pipeline, as shown in the *Fine-tuning pipelines on Red Hat OpenShift AI guided example*. The AI pipelines in this example use *Training Hub algorithms* to fine-tune a model, evaluate it, and register it.


## Additional resources

-   [Knowledge Tuning example](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/knowledge-tuning)
-   [Kubeflow Pipeline example](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/knowledge-tuning/Kubeflow_Pipeline)
-   [Fine-tuning pipelines on Red Hat OpenShift AI guided example](https://github.com/red-hat-data-services/red-hat-ai-examples/tree/main/examples/fine-tuning/pipelines/training-hub)
-   [Training Hub algorithms](https://github.com/Red-Hat-AI-Innovation-Team/training_hub/tree/main)
