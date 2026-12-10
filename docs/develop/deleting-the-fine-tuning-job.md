---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete the fine-tuning job {#deleting-the-fine-tuning-job}

When you no longer need the fine-tuning job, delete the job to release the resources.

## Prerequisites

-   You have created a fine-tuning job as described in [Running the fine-tuning job](running-the-fine-tuning-job.md).

## About this task

!!! note
    The code in this procedure specifies how to delete the example fine-tuning job. If you created the example fine-tuning job named `sft`, you can run the example code without editing it.

    Alternatively, you can modify this example code to specify the name of your fine-tuning job.

## Procedure

1.  Open the workbench, as follows:

    1.  Log in to the Red Hat OpenShift AI web console.

    2.  Click **Projects** and click your project.

    3.  Click the **Workbenches** tab. If your workbench is not already running, start the workbench.

    4.  Click the **Open** link to open the IDE in a new window.

2.  Click **File → Open**, and open the Jupyter notebook that you used to configure and run the example fine-tuning job.

3.  Create a cell with the following content:

    ```
    client.delete_job(name="sft")
    ```

4.  Optional: If you want to delete a different job, edit the content to replace `sft` with the name of your job.

5.  Run the cell to delete the job.


## Verification

1.  In the OpenShift Console, in the **Administrator** perspective, click **Workloads → Jobs**.
2.  From the **Project** list, select your project.
3.  Verify that the specified job is not listed.
