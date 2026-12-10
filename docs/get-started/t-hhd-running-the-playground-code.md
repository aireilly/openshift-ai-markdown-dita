---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run the playground code {#t-hhd-running-the-playground-code}

Now that the workbench is set up, you can move your Playground functionality to code.

## Prerequisites

-   The Playground code has been exported as described in [Export your playground code](t-hhd-exporting-playground-code.md).
-   A workbench is set up, as described in [Create a workbench](t-hhd-creating-a-workbench.md).

## About this task

!!! note
    If you no longer have the exported code, re-export it by following [Export your playground code](t-hhd-exporting-playground-code.md).

## Procedure

1.  Go to your workbench and create a new notebook. Right-click in the file browser and click **New Notebook**. If a modal asks you to select a kernel, click **Select**.

    ![Create a new notebook](../images/t-hhd-new-notebook.png)

2.  In the first cell, enter the following command and run it:

    ```terminal
    !pip install ogx
    ```

3.  Create a second cell and paste the code from the Playground into it. Before you run it, modify the line that sets OGX\_URL. Replace that line with:

    ```python
    with open("/var/run/secrets/kubernetes.io/serviceaccount/namespace") as f:
        _namespace = f.read().strip()
    
    OGX_URL = f"http://lsd-genai-playground-service.{_namespace}.svc.cluster.local:8321"
    ```

    ![Notebook Output](../images/t-hhd-set-llama-stack-url.png)

4.  Run the cell and observe the output.

    !!! note
        This code does not stream, so the response might take a few minutes if you are running on CPU.

    ![Notebook Output](../images/t-hhd-notebook-output.png)

5.  Save your notebook by pressing **Ctrl\+S**, and name it `request-model` when prompted in the modal.

    ![Save the notebook](../images/t-hhd-rename-and-save.png)


## Verification

-   After the cell finishes running, you see an answer similar to the answer you got in the Playground.
-   From here, you can start modifying the code and integrate it into an AI application.

## Next steps

With a code environment set up and a working connection to your model, you can look at how the system behaves. See [Observability and tracing](t-hhd-observability-and-tracing.md).
