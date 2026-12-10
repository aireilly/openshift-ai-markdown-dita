---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare a project for draft model training {#prepare-a-project-for-draft-model-training}

Select or create the project that holds the workbench, shared storage, TrainJobs, and any external vLLM service for draft model training in Red Hat OpenShift AI.

## Prerequisites

-   You have the permissions described in [draft-model-training-permissions.md](draft-model-training-permissions.md).
-   You can sign in to the Red Hat OpenShift AI dashboard.

## About this task

A project organizes your workbenches, cluster storage, and draft model training jobs in one place. You can create a new project or reuse an existing one.

Use one project for the workbench, the PVC, the TrainJobs, and any external vLLM service. An external service that must mount the same PVC as a training job must run in the same project.

## Procedure

1.  Sign in to the Red Hat OpenShift AI dashboard.

    For the sign-in procedure, see the Red Hat OpenShift AI getting started documentation.

2.  Click **Projects**.

3.  Open the project that you want to use, or click **Create project**.

4.  If you create a project, enter a unique name and an optional description, then click **Create**.

    The project opens and shows its details page.

5.  Record the project name.

    You use the project name when you configure the workbench, the shared storage, and any external vLLM service.


## Verification

The project details page opens. Confirm that you can access its **Workbenches** and **Cluster storage** tabs.

## Next steps

Continue with [create-a-workbench-with-shared-storage.md](create-a-workbench-with-shared-storage.md) to create a workbench with shared storage.

<related-links>
&#10;    <link href="draft-model-training-permissions.md" format="markdown">&#10;      <linktext>Draft model training permissions</linktext>&#10;    </link>&#10;    <link href="create-a-workbench-with-shared-storage.md" format="markdown">&#10;      <linktext>Create a workbench with shared storage</linktext>&#10;    </link>&#10;    <link keyref="rhoai-login">&#10;      <linktext>Log in to Red Hat OpenShift AI</linktext>&#10;    </link>&#10;  
</related-links>
