---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Feature Store data types {#understanding-feature-store-data-types}

Feature Store supports multiple data types for building features for real-time model serving and maintaining compliance with data handling regulations.

## Data type categories {#_data_type_categories .section}

Feature Store organizes data types into six categories:

Primitive types
:   Basic scalar values such as integers, floats, strings, booleans, timestamps, and UUIDs.

Array types
:   Ordered lists of values for any primitive type.

JSON types
:   Opaque JSON data stored as strings at the protocol buffer level, with native JSON support in compatible backends.

Map types
:   Dictionary-like structures with string keys and values of any supported Feature Store type, including nested maps.

Set types
:   Collections of unique values for any primitive type. Duplicates are automatically removed.

Struct types
:   Schema-aware structured types with named, typed fields. Unlike maps, structs declare field names and types for schema validation.

## Choosing data types {#_choosing_data_types .section}

Consider backend compatibility and performance when selecting data types. Different backends provide varying levels of native support for complex types such as JSON, Map, and Struct. For complete type specifications, backend support tables, and usage examples, see *Feature Store data type reference*.

## Additional resources

-   [Feast type system](https://docs.feast.dev/reference/type-system)
