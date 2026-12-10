---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Entities for organizing features {#about-organizing-features-by-using-entities}

Within a feature view, you can group features that share a conceptual link or relationship together to define an entity. You can think of an entity as a primary key that you can use to fetch features. Typically, an entity maps to the domain of your use case.

For example, a fraud detection use case could have customers and transactions as their entities, with group-related features that correspond to these customers and transactions.

A feature does not have to be associated with an entity. For example, a feature of a customer entity could be the number of transactions they have made on an average month, while a feature that is not observed on a specific entity could be the total number of transactions made by all users in the last month.

```python
customer = Entity(name='dob_ssn', join_keys=['dob_ssn'])
```

The entity name uniquely identifies the entity. The join key identifies the physical primary key on which feature values are joined together for feature retrieval.

The following table shows example data with a single entity column \(`dob_ssn`\) and two feature columns \(`credit_card_due` and `bankruptcies`\).

**Example data showing an entity and features**

<table>
<thead>
<tr><th>row</th><th>timestamp</th><th>dob_ssn</th><th>credit_card_due</th><th>bankruptcies</th></tr>
</thead>
<tbody>
<tr><td><p>1</p></td><td><p>5/22/2025 0:00:00</p></td><td><p>19530219_5179</p></td><td><p>833</p></td><td><p>0</p></td></tr>
<tr><td><p>2</p></td><td><p>5/22/2025 0:00:00</p></td><td><p>19500806_6783</p></td><td><p>1297</p></td><td><p>0</p></td></tr>
<tr><td><p>3</p></td><td><p>5/22/2025 0:00:00</p></td><td><p>19690214_3370</p></td><td><p>3912</p></td><td><p>1</p></td></tr>
<tr><td><p>4</p></td><td><p>5/22/2025 0:00:00</p></td><td><p>19570513_7405</p></td><td><p>8840</p></td><td><p>0</p></td></tr>
</tbody>
</table>
