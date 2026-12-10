---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# About OpenShell for agent workloads {#about-openshell-agent-workloads}

OpenShell runs AI agent workloads in isolated sandboxes whose access to models, tools, and services is governed by configured policy and connections.

## What OpenShell provides {#section_purpose .section}

In Red Hat OpenShift AI, OpenShell provides sandboxed execution environments for AI agent workloads as part of the Agent Ops experience. AI agents often need access to files, APIs, and credentials to perform tasks. However, granting this access can introduce security risks. OpenShell gives teams a way to run an agent workload in an isolated sandbox with explicit control over the models, tools, services, and network endpoints that the workload can reach. The access an agent is granted is defined by configuration rather than left open by default.

A sandbox runs the workload that you place in it. An agent can run entirely inside a sandbox, or an external agent can use OpenShell to run selected code inside a sandbox. In the second pattern, only the code that runs inside the sandbox is subject to the sandbox controls; the external agent itself runs outside OpenShell. OpenShell applies the controls that an administrator configures; it does not by itself guarantee complete isolation of everything an agent does.

## Gateways, workspaces, and sandboxes {#section_objects .section}

OpenShell organizes agent workloads around three objects:

Gateway
:   The control point for OpenShell. The gateway authenticates each request against your identity provider, applies access rules, and manages the workspace and sandbox objects. In the Red Hat OpenShift AI 3.6 deployment, one gateway runs per namespace.

Workspace
:   A logical grouping, managed by the gateway, that holds sandboxes together with the members, model and service providers, and templates available to them. A workspace is a gateway resource, not an OpenShift namespace.

Sandbox
:   The isolated environment in which a workload runs. A sandbox belongs to a workspace and requires an active gateway. You create, stop, start, and delete a sandbox during its lifecycle.

What a sandbox can reach is determined by the providers and the policy that are configured for it. Providers configure connections to models and services, including the credentials needed to access them. Sandbox policies control the workload's access to network resources and the filesystem.

## Dashboard and CLI access {#section_interfaces .section}

Each gateway has its own standalone OpenShell dashboard: a web interface that is deployed with the gateway, in the same namespace, behind your organization's OIDC provider. In Red Hat OpenShift AI 3.6, the OpenShell dashboard is separate from the OpenShift AI dashboard.

The OpenShell command-line interface \(CLI\) is another way to work with OpenShell. The dashboard and the CLI do not expose the same set of capabilities: for example, SSH access to a sandbox and local port forwarding are available only through the CLI. Choose the interface that supports the task you need to perform.

## Administrator and developer responsibilities {#section_roles .section}

OpenShell separates preparing an environment from using it, so that one reader can set up access and another can run workloads within it. One person can perform both roles.

Platform administrators
:   Install the gateway and its dashboard, configure authentication through an OIDC identity provider, and manage workspaces, membership, providers, and policies. Access depends on two layers: the role carried in a user's OIDC token, and a membership record stored by OpenShell. A platform administrator manages workspaces, while an ordinary user needs membership in each workspace they use.

Agent developers
:   Connect to the prepared environment with their own credentials and run an existing agent workload in a sandbox, then check its behavior within the configured access and limits. Developers do not repeat the installation.

For example, an administrator creates a workspace and grants a developer access to it; the developer then signs in and runs an agent in a sandbox within that workspace. If you are preparing OpenShell, continue by deploying the gateway and dashboard and configuring access. If an administrator has already prepared your access, continue by connecting to the environment and running an agent.

## Technology Preview in Red Hat OpenShift AI 3.6 {#section_release .section}

OpenShell is a Technology Preview feature in Red Hat OpenShift AI 3.6. It is installed with Helm charts through the provided installer, as a standalone gateway and dashboard. The OpenShift AI Operator does not deploy or manage OpenShell in this release.
