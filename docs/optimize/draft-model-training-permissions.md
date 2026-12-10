---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Draft model training permissions {#draft-model-training-permissions}

Confirm the read and manage permissions that the job performer needs on projects, workbenches, TrainJobs, runtimes, evaluation jobs, and serving resources.

## Read and manage permissions {.section}

Before you begin, ask your cluster administrator to confirm or grant the access described in this topic. **Read** means `get`, `list`, and `watch`. **Manage** means those read permissions plus `create`, `update`, and `patch`.

Resource-changing permissions apply to your selected project. You do not need cluster-administrator privileges.

## Permissions by area {.section}

**Required permissions**

| Area | Access | Resources and scope |
|---|---|---|
| Project | Read, and create or use a project | `get` access to the selected `projects` and `namespaces` resources, restricted to the project name through `resourceNames`. |
| Workspace | Manage and read | Manage workbenches as `notebooks`, view `imagestreams`, and read shared PVCs. Request PVC creation permission if you create storage. |
| Training | Manage and read | Manage `trainjobs`. View job status, pods, JobSets, events, and quotas. Read pod logs. |
| Runtimes | Read | Read cluster-wide `clustertrainingruntimes` and project-scoped `trainingruntimes`. |
| Evaluation | Manage and read | Manage `jobs` and `configmaps`. View job status and logs. |
| Serving | Manage and read | Manage `servingruntimes` and `inferenceservices`. View services and logs, and access the endpoint. |
| Optional utilities | Create when used | Request `create` on `pods/exec` or `pods/portforward` only when you use them. Deploying an external vLLM service also requires permission to manage its Deployment and Service. |

## Scope and deletion {.section}

Request `delete` permission only for resources that you clean up or recreate. Request `delete` on PVCs only if you intend to remove the shared storage.

Deleting a PVC removes the verifier model, dataset, extracted hidden states, and checkpoints that it stores. Confirm that you no longer need those files before you request deletion.

For the project procedure, see [prepare-a-project-for-draft-model-training.md](prepare-a-project-for-draft-model-training.md). For the workbench procedure, see [create-a-workbench-with-shared-storage.md](create-a-workbench-with-shared-storage.md).

## Additional resources

-   [Prepare a project for draft model training](prepare-a-project-for-draft-model-training.md)
-   [Create a workbench with shared storage](create-a-workbench-with-shared-storage.md)
