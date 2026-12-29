

# AnalyticsGroup


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**keys** | [**Map&lt;String, AnalyticsValuesValue&gt;**](AnalyticsValuesValue.md) | Maps output labels to non-null scalar values. Decode each value using columns. INT64 and DECIMAL are strings. Omit null-valued properties from row values, group keys and aggregates, including unmatched columns of a left join. Preserve false, zero and empty strings. A required map with no non-null values is returned as an empty object. |  |
|**aggregates** | [**Map&lt;String, AnalyticsValuesValue&gt;**](AnalyticsValuesValue.md) | Maps output labels to non-null scalar values. Decode each value using columns. INT64 and DECIMAL are strings. Omit null-valued properties from row values, group keys and aggregates, including unmatched columns of a left join. Preserve false, zero and empty strings. A required map with no non-null values is returned as an empty object. |  |



