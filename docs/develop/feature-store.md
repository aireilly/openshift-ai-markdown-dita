---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage machine learning features {#feature-store}

Manage machine learning features with Feature Store: define and store features, configure the data stores and compute engines that serve them, and retrieve features for model training and inference.

A machine learning \(ML\) feature is a measurable property or attribute within a data set that a machine learning model can analyze to learn patterns and make decisions. Examples of features include a customer’s purchase history, demographic data such as age and location, weather conditions, and financial market data. You can use these features to train models for tasks such as personalized product recommendations, fraud detection, and predictive maintenance.

In machine learning, a *feature*, also referred to as a field, is an individual measurable property. A feature is used as an input signal to a predictive model. For example, if a bank’s loan department is trying to predict whether an applicant should be approved for a loan, a useful feature might be whether they have filed for bankruptcy in the past or how much credit card debt they currently carry.

Features are prepared data that help machine learning models understand patterns in the world. Feature engineering is the process of selecting, manipulating, and transforming raw data into features that can be used in supervised learning. As shown in the following table, a feature refers to an entire column in a dataset, for example, **credit\_score**. A feature value refers to a single value in a feature column, such as **730**.

**A feature represents a column in a data table**

<table>
<tbody>
<tr><td><p>customer_id</p></td><td><p>avg_cc_balance</p></td><td><p>credit_score</p></td><td><p>bankruptcy</p></td></tr>
<tr><td><p>1005</p></td><td><p>500.00</p></td><td><p>730</p></td><td><p>0</p></td></tr>
<tr><td><p>982</p></td><td><p>20000.00</p></td><td><p>570</p></td><td><p>2</p></td></tr>
<tr><td><p>1001</p></td><td><p>1400.00</p></td><td><p>600</p></td><td><p>0</p></td></tr>
</tbody>
</table>

<related-links>
&#10;    <link format="html" href="https://github.com/feast-dev/feast/tree/master/infra/feast-operator/config/samples" scope="external">&#10;      <linktext>Feast Operator configuration samples</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/feast-dev/feast/blob/stable/infra/feast-operator/docs/api/markdown/ref.md" scope="external">&#10;      <linktext>Feast API documentation</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.feast.dev/getting-started/concepts" scope="external">&#10;      <linktext>Feast documentation</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.feast.dev/getting-started/use-cases" scope="external">&#10;      <linktext>Feast Getting Started: Use Cases</linktext>&#10;    </link>&#10;  
</related-links>
