---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store data type reference {#feature-store-data-type-reference}

You can reference the data type specifications, backend support tables, and usage examples for Feature Store.

## Primitive data types {#_primitive_data_types .section}

The following table represents all the primitive data types that Feature Store supports:

<table>
<thead>
<tr><th>Feature Store Type</th><th>Python Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Int32</p></td><td><p>int</p></td><td><p>32-bit signed integer</p></td></tr>
<tr><td><p>Int64</p></td><td><p>int</p></td><td><p>64-bit signed integer</p></td></tr>
<tr><td><p>Float32</p></td><td><p>float</p></td><td><p>32-bit floating point</p></td></tr>
<tr><td><p>Float64</p></td><td><p>float</p></td><td><p>64-bit floating point</p></td></tr>
<tr><td><p>String</p></td><td><p>str</p></td><td><p>string/text value</p></td></tr>
<tr><td><p>Bytes</p></td><td><p>bytes</p></td><td><p>Binary data</p></td></tr>
<tr><td><p>Bool</p></td><td><p>bool</p></td><td><p>Boolean value</p></td></tr>
<tr><td><p>UnixTimestamp</p></td><td><p>datetime</p></td><td><p>Unix timestamp (nullable)</p></td></tr>
<tr><td><p>Uuid</p></td><td><p>uuid.UUID</p></td><td><p>UUID (any version)</p></td></tr>
<tr><td><p>TimeUuid</p></td><td><p>uuid.UUID</p></td><td><p>Time-based UUID (version 1)</p></td></tr>
<tr><td><p>Decimal</p></td><td><p>decimal.Decimal</p></td><td><p>Arbitrary-precision decimal number</p></td></tr>
</tbody>
</table>

## Array data types {#_array_data_types .section}

All primitive types have corresponding array types for storing lists of values. The following table shows the available array data types:

<table>
<thead>
<tr><th>Feature Store type</th><th>Python type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Array(Int32)</p></td><td><p>List[int]</p></td><td><p>A list of 32-bit integers.</p></td></tr>
<tr><td><p>Array(Int64)</p></td><td><p>List[int]</p></td><td><p>List of 64-bit integers</p></td></tr>
<tr><td><p>Array(Float32)</p></td><td><p>List[float]</p></td><td><p>List of 32-bit floats</p></td></tr>
<tr><td><p>Array(Float64)</p></td><td><p>List[float]</p></td><td><p>List of 64-bit floats</p></td></tr>
<tr><td><p>Array(String)</p></td><td><p>List[str]</p></td><td><p>List of strings</p></td></tr>
<tr><td><p>Array(Bytes)</p></td><td><p>List[bytes]</p></td><td><p>List of binary data</p></td></tr>
<tr><td><p>Array(Bool)</p></td><td><p>List[bool]</p></td><td><p>List of booleans</p></td></tr>
<tr><td><p>Array(UnixTimestamp)</p></td><td><p>List[datetime]</p></td><td><p>List of timestamps</p></td></tr>
<tr><td><p>Array(Uuid)</p></td><td><p>List[uuid.UUID]</p></td><td><p>A list of UUIDs.</p></td></tr>
<tr><td><p>Array(TimeUuid)</p></td><td><p>List[uuid.UUID]</p></td><td><p>List of time-based UUIDs</p></td></tr>
<tr><td><p>Array(Decimal)</p></td><td><p>List[decimal.Decimal]</p></td><td><p>List of arbitrary-precision decimals</p></td></tr>
</tbody>
</table>

## JSON data types {#_json_data_types .section}

The JSON type represents opaque JSON data. Unlike a Map, which provides schema-free key-value storage, the system stores JSON as a string at the protobuf level. However, backends use native JSON types when available. The following table provides the type, Python type and description:

<table>
<thead>
<tr><th>Feature Store Type</th><th>Python Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>JSON</p></td><td><p>str (JSON-encoded)</p></td><td><p>JSON data stored as a string in protocol buffers.</p></td></tr>
<tr><td><p>Array(Json)</p></td><td><p>List[str]</p></td><td><p>A list of JSON-encoded strings.</p></td></tr>
</tbody>
</table>

**Backend support for JSON data types**

The following table shows the native types that each backend uses to support JSON data types:

<table>
<thead>
<tr><th>Backend</th><th>Native type</th></tr>
</thead>
<tbody>
<tr><td><p>PostgreSQL</p></td><td><p>jsonb</p></td></tr>
<tr><td><p>Snowflake</p></td><td><p>JSON / VARIANT</p></td></tr>
<tr><td><p>Redshift</p></td><td><p>json</p></td></tr>
<tr><td><p>BigQuery</p></td><td><p>JSON</p></td></tr>
<tr><td><p>Spark</p></td><td><p>Not natively distinguished from String</p></td></tr>
<tr><td><p>MSSQL</p></td><td><p>nvarchar(max)</p></td></tr>
</tbody>
</table>

!!! note
    If the native type of a backend is ambiguous, such as when PostgreSQL jsonb could be Map or JSON, the schema-declared Feature Store type takes precedence. Feature Store uses the backend-to-Feast mappings only during schema inference when you do not provide an explicit type.

## Map data types {#_map_data_types .section}

You can store dictionary-like data structures using map data types. The following table shows the available map data types:

<table>
<thead>
<tr><th>Feature Store Type</th><th>Python Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Map</p></td><td><p>Dict[str, Any]</p></td><td><p>A dictionary with string keys and values of any supported Feature Store type, including nested maps.</p></td></tr>
<tr><td><p>Array(Map)</p></td><td><p>List[Dict[str, Any]]</p></td><td><p>A list of dictionaries.</p></td></tr>
</tbody>
</table>

!!! note
    You must use strings for map keys, but you can use any supported Feature Store type for map values, such as primitives, arrays, or nested maps.

**Backend support for map data types**

The following table shows the native types that each backend uses to support map data types:

<table>
<thead>
<tr><th>Backend</th><th>Native Type</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td><p>PostgreSQL</p></td><td><p>jsonb, jsonb[]</p></td><td><p>jsonb → Map, jsonb[] → Array(Map)</p></td></tr>
<tr><td><p>Snowflake</p></td><td><p>VARIANT, OBJECT</p></td><td><p>Inferred as Map</p></td></tr>
<tr><td><p>Redshift</p></td><td><p>SUPER</p></td><td><p>Inferred as Map</p></td></tr>
<tr><td><p>Spark</p></td><td><p>map&lt;string,string&gt;</p></td><td><p>map&lt;&gt; → Map, array&lt;map&lt;&gt;&gt; → Array(Map)</p></td></tr>
<tr><td><p>Athena</p></td><td><p>map</p></td><td><p>Inferred as Map</p></td></tr>
<tr><td><p>MSSQL</p></td><td><p>nvarchar(max)</p></td><td><p>Serialized as string</p></td></tr>
<tr><td><p>DynamoDB / Redis</p></td><td><p>Proto bytes</p></td><td><p>Full proto Map support</p></td></tr>
</tbody>
</table>

**Map type usage examples**

You can use maps to store complex nested data structures. The following table shows several map options:

```python
# Simple map
user_preferences = {
    "theme": "dark",
    "language": "en",
    "notifications_enabled": True,
    "font_size": 14
}

# Nested map
metadata = {
    "profile": {
        "bio": "Software engineer",
        "location": "San Francisco"
    },
    "stats": {
        "followers": 1000,
        "posts": 250
    }
}

# List of maps
activity_log = [
    {"action": "login", "timestamp": "2024-01-01T10:00:00", "ip": "192.168.1.1"},
    {"action": "purchase", "timestamp": "2024-01-01T11:30:00", "amount": 99.99},
    {"action": "logout", "timestamp": "2024-01-01T12:00:00"}
]
```

## Set data types {#_set_data_types .section}

All primitive types have corresponding set types to store unique values. The following table shows the available set data types:

<table>
<thead>
<tr><th>Feature Store type</th><th>Python type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Set(Int32)</p></td><td><p>Set[int]</p></td><td><p>Set of unique 32-bit integers</p></td></tr>
<tr><td><p>Set(Int64)</p></td><td><p>Set[int]</p></td><td><p>Set of unique 64-bit integers</p></td></tr>
<tr><td><p>Set(Float32)</p></td><td><p>Set[float]</p></td><td><p>Set of unique 32-bit floats</p></td></tr>
<tr><td><p>Set(Float64)</p></td><td><p>Set[float]</p></td><td><p>Set of unique 64-bit floats</p></td></tr>
<tr><td><p>Set(String)</p></td><td><p>Set[str]</p></td><td><p>Set of unique strings</p></td></tr>
<tr><td><p>Set(Bytes)</p></td><td><p>Set[bytes]</p></td><td><p>Set of unique binary data</p></td></tr>
<tr><td><p>Set(Bool)</p></td><td><p>Set[bool]</p></td><td><p>Set of unique booleans</p></td></tr>
<tr><td><p>Set(UnixTimestamp)</p></td><td><p>Set[datetime]</p></td><td><p>Set of unique timestamps</p></td></tr>
<tr><td><p>Set(Uuid)</p></td><td><p>Set[uuid.UUID]</p></td><td><p>Set of unique UUIDs</p></td></tr>
<tr><td><p>Set(TimeUuid)</p></td><td><p>Set[uuid.UUID]</p></td><td><p>Set of unique time-based UUIDs</p></td></tr>
<tr><td><p>Set(Decimal)</p></td><td><p>Set[decimal.Decimal]</p></td><td><p>Set of unique arbitrary-precision decimals</p></td></tr>
</tbody>
</table>

!!! note
    When you convert lists or other iterables to sets, the set automatically removes duplicate values.

## Struct data types {#_struct_data_types .section}

The Struct type provides a data structure with named, typed fields. You must declare field names and their types to enable schema validation. The following table shows the available struct data types:

<table>
<thead>
<tr><th>Feature Store Type</th><th>Python Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Struct({"field": Type, …​})</p></td><td><p>Dict[str, Any]</p></td><td><p>This includes named fields with typed values.</p></td></tr>
<tr><td><p>Array(Struct({"field": Type, …​}))</p></td><td><p>List[Dict[str, Any]]</p></td><td><p>A list of structs.</p></td></tr>
</tbody>
</table>

**Struct data types example**

```python
from feast.types import Struct, String, Int32, Array

# Struct with named, typed fields
address_type = Struct({"street": String, "city": String, "zip": Int32})
Field(name="address", dtype=address_type)

# Array of structs
items_type = Array(Struct({"name": String, "quantity": Int32}))
Field(name="order_items", dtype=items_type)
```

**Backend support for struct data types**

The following table shows the native types that each backend uses to support struct data types:

<table>
<thead>
<tr><th>Backend</th><th>Native Type</th></tr>
</thead>
<tbody>
<tr><td><p>BigQuery</p></td><td><p>STRUCT / RECORD</p></td></tr>
<tr><td><p>Spark</p></td><td><p>struct&lt;…​&gt; / array&lt;struct&lt;…​&gt;&gt;</p></td></tr>
<tr><td><p>PostgreSQL</p></td><td><p>jsonb (serialized)</p></td></tr>
<tr><td><p>Snowflake</p></td><td><p>VARIANT (serialized)</p></td></tr>
<tr><td><p>MSSQL</p></td><td><p>nvarchar(max) (serialized)</p></td></tr>
<tr><td><p>DynamoDB / Redis</p></td><td><p>Proto bytes</p></td></tr>
</tbody>
</table>

## Complete feature view example {#_complete_feature_view_example .section}

The following example demonstrates a feature view that uses multiple data types:

```python
from datetime import timedelta
from feast import Entity, FeatureView, Field, FileSource
from feast.types import (
    Int32, Int64, Float32, Float64, String, Bytes, Bool, UnixTimestamp,
    Uuid, TimeUuid, Decimal, Json, Array, Set, Map, Struct
)

# Define a data source
user_features_source = FileSource(
    path="data/user_features.parquet",
    timestamp_field="event_timestamp",
)

# Define an entity
user = Entity(
    name="user_id",
    description="User identifier",
)

# Define a feature view with all supported types
user_features = FeatureView(
    name="user_features",
    entities=[user],
    ttl=timedelta(days=1),
    schema=[
        # Primitive types
        Field(name="age", dtype=Int32),
        Field(name="account_balance", dtype=Int64),
        Field(name="transaction_amount", dtype=Float32),
        Field(name="credit_score", dtype=Float64),
        Field(name="username", dtype=String),
        Field(name="profile_picture", dtype=Bytes),
        Field(name="is_active", dtype=Bool),
        Field(name="last_login", dtype=UnixTimestamp),
        Field(name="session_id", dtype=Uuid),
        Field(name="event_id", dtype=TimeUuid),
        Field(name="price", dtype=Decimal),

        # Array types
        Field(name="daily_steps", dtype=Array(Int32)),
        Field(name="transaction_history", dtype=Array(Int64)),
        Field(name="ratings", dtype=Array(Float32)),
        Field(name="portfolio_values", dtype=Array(Float64)),
        Field(name="favorite_items", dtype=Array(String)),
        Field(name="document_hashes", dtype=Array(Bytes)),
        Field(name="notification_settings", dtype=Array(Bool)),
        Field(name="login_timestamps", dtype=Array(UnixTimestamp)),
        Field(name="related_session_ids", dtype=Array(Uuid)),
        Field(name="event_chain", dtype=Array(TimeUuid)),
        Field(name="historical_prices", dtype=Array(Decimal)),

        # Set types (unique values only)
        Field(name="visited_pages", dtype=Set(String)),
        Field(name="unique_categories", dtype=Set(Int32)),
        Field(name="tag_ids", dtype=Set(Int64)),
        Field(name="preferred_languages", dtype=Set(String)),
        Field(name="unique_device_ids", dtype=Set(Uuid)),
        Field(name="unique_event_ids", dtype=Set(TimeUuid)),
        Field(name="unique_prices", dtype=Set(Decimal)),

        # Map types
        Field(name="user_preferences", dtype=Map),
        Field(name="metadata", dtype=Map),
        Field(name="activity_log", dtype=Array(Map)),

        # Nested collection types
        Field(name="weekly_scores", dtype=Array(Array(Float64))),
        Field(name="unique_tags_per_category", dtype=Array(Set(String))),

        # JSON type
        Field(name="raw_event", dtype=Json),

        # Struct type
        Field(name="address", dtype=Struct({"street": String, "city": String, "zip": Int32})),
        Field(name="order_items", dtype=Array(Struct({"name": String, "qty": Int32}))),
    ],
    source=user_features_source,
)
```
