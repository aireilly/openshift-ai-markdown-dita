---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Feature definitions {#about-feature-definitions}

A machine learning feature is a measurable property or *field* within a data set that a machine learning model can analyze to learn patterns and make decisions. In Feature Store, you define a feature by defining the name and data type of a field.

A feature definition is a schema that includes the field name and data type, as shown in the following example:

```python
from feast import Field
from feast.types import Int64

credit_card_amount_due = Field(
    name="credit_card_amount_due",
    dtype=Int64
)
```

For a list of supported data types for fields in Feature Store, see the `feast.types` module in the Feast documentation.

In addition to field name and data type, a feature definition can include additional metadata, specified as descriptions of features, as shown in the following example:

```python
from feast import Field
from feast.types import Int64


credit_card_amount_due = Field(
    name="credit_card_amount_due",
    dtype=Int64,
    description="Credit card amount due for user",
    tags={"team": "loan_department"},
)
```

## Additional resources

-   [module in the Feast documentation](https://rtd.feast.dev/en/master/feast.html#module-feast.types)
