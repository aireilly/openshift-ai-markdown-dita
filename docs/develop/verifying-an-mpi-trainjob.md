---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify an MPI TrainJob and view logs {#verifying-an-mpi-trainjob}

Check that an MPI TrainJob completed, and read the launcher and node pod logs to confirm that every MPI rank ran.

## Prerequisites

-   You have submitted an MPI TrainJob, for example `mpi-quickstart`.
-   You have installed the OpenShift CLI \(`oc`\), logged in, and selected the project that contains the job.

## Procedure

1.  Check the TrainJob status.

    ```terminal
    $ oc get trainjob mpi-quickstart
    ```

2.  List the pods that belong to the job.

    ```terminal
    $ oc get pods -l jobset.sigs.k8s.io/jobset-name=mpi-quickstart -o wide
    ```

    The list includes one launcher pod and one or more node pods. The `-o wide` option shows which cluster node each pod runs on.

3.  View the launcher logs. The launcher log holds the output of your program.

    ```terminal
    $ launcher_pod=$(oc get pods -l jobset.sigs.k8s.io/jobset-name=mpi-quickstart,jobset.sigs.k8s.io/replicatedjob-name=launcher -o jsonpath='{.items[0].metadata.name}')
    $ oc logs "$launcher_pod" -c node
    ```

4.  View the logs of a node pod.

    ```terminal
    $ node_pod=$(oc get pods -l jobset.sigs.k8s.io/jobset-name=mpi-quickstart,jobset.sigs.k8s.io/replicatedjob-name=node -o jsonpath='{.items[0].metadata.name}')
    $ oc logs "$node_pod" -c node
    ```

    The node pod runs the SSH daemon, so its log shows connection activity rather than program output.

5.  If the job does not start or does not complete, view the events for the TrainJob and its pods.

    ```terminal
    $ oc describe trainjob mpi-quickstart
    $ oc describe pod "$launcher_pod"
    ```


## Verification

-   The TrainJob shows the `Complete` condition.
-   The launcher log contains one result line for each rank. For the `mpi-quickstart` example, the log includes both of the following lines:

    ```text
    MPI rank 0/2: sum=3.0
    MPI rank 1/2: sum=3.0
    ```

    Both lines show that both ranks contributed to the result.


For more information about fixing jobs that do not start, see [MPI TrainJob startup issues](mpi-trainjob-startup-issues.md).

!!! note
    During initialization, the launcher pod might briefly show a `CrashLoopBackOff` status while it waits for worker daemons to become reachable. This is expected behavior, and the pod reconciles automatically after the worker nodes attach.

## Additional resources

-   [Run an MPI TrainJob by using a manifest](running-an-mpi-trainjob-by-using-a-manifest.md)
