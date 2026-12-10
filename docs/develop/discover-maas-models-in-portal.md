---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Discover models in the MaaS Portal {#discover-maas-models-in-portal}

In the MaaS Portal, you can find the model endpoints that are available to your account and use the endpoint information in your applications.

## Prerequisites

-   You are signed in to the MaaS Portal.
-   Your administrator has granted your account access to a model.

## Procedure

1.  Open **Model endpoints**.

2.  Find the model that you want to use and review the endpoint information shown for it.

    Use the endpoint URL and any model identifier that the portal shows. When model catalogs are federated across connected sites, the portal shows the models available to your account in one catalog. The platform handles site selection and request routing; you do not select a site.

3.  Configure your application to send inference requests to the model endpoint and include an API key in each request.

    When API key federation is configured, a key created in the portal can also work with models served by connected sites.


## Verification

You have the endpoint URL and model identifier for the model that you want to use. If you cannot find a model, ask your administrator to check your subscription and model access.
