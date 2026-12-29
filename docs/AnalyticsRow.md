

# AnalyticsRow


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Opaque primary row identifier. Select documentId to reference a FormKiQ document. |  |
|**joinedIds** | **Map&lt;String, String&gt;** | Matched secondary aliases and their opaque row identifiers. |  [optional] |
|**values** | [**Map&lt;String, AnalyticsValuesValue&gt;**](AnalyticsValuesValue.md) | Maps output labels to non-null scalar values. Decode each value using columns. INT64 and DECIMAL are strings. Omit null-valued properties from row values, group keys and aggregates, including unmatched columns of a left join. Preserve false, zero and empty strings. A required map with no non-null values is returned as an empty object. |  |



