---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Discover models and find endpoints {#find-maas-models}

In Red Hat OpenShift AI, models published to Models-as-a-Service \(MaaS\) are available through the **AI asset endpoints** page in the OpenShift AI dashboard and through the **Model endpoints** page in the MaaS Portal. Use the procedure for the interface that you use.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard or the MaaS Portal.
-   Your administrator has granted your account access to a model.

## About this task

When model catalogs are federated across connected sites, the MaaS Portal can show eligible models together in one catalog. The platform handles site selection and request routing; you do not select a site. The models and details available to you depend on your subscriptions and the information published for each model.

## Verification

You have the endpoint URL and the model identifier for the model that you want to use. Your application can send inference requests using the access granted to your account. If you cannot find a model or a request is denied, ask your administrator to check your subscription and model access.

## Additional resources

-   [Create an API key](create-user-api-key.md)
-   [Make API calls to models](make-api-calls-to-maas-models.md)
-   [Test models in the playground](test-maas-models-in-playground.md)
-   [View your subscriptions and limits](viewing-your-maas-subscriptions.md)
