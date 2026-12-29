

# SearchAnalyticsResponse

Exactly one result shape is returned. Count is a decimal string. Only row results include hasMore and only non-final pages include continuationToken.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**columns** | [**Map&lt;String, InnerEnum&gt;**](#Map&lt;String, InnerEnum&gt;) | Includes every output label and type, even when its value is omitted from every result. DECIMAL is available only for aggregate results. |  [optional] |
|**rows** | [**List&lt;AnalyticsRow&gt;**](AnalyticsRow.md) |  |  [optional] |
|**returnedCount** | **Integer** | Number of rows in this page or groups returned. |  [optional] |
|**hasMore** | **Boolean** |  |  [optional] |
|**continuationToken** | **String** |  |  [optional] |
|**count** | **String** | Decimal string from 0 to 9223372036854775807. Offset skips once and limit applies across pages. |  [optional] |
|**aggregates** | [**Map&lt;String, AnalyticsValuesValue&gt;**](AnalyticsValuesValue.md) | Maps output labels to non-null scalar values. Decode each value using columns. INT64 and DECIMAL are strings. Omit null-valued properties from row values, group keys and aggregates, including unmatched columns of a left join. Preserve false, zero and empty strings. A required map with no non-null values is returned as an empty object. |  [optional] |
|**groups** | [**List&lt;AnalyticsGroup&gt;**](AnalyticsGroup.md) |  |  [optional] |



## Enum: Map&lt;String, InnerEnum&gt;

| Name | Value |
|---- | -----|
| BOOLEAN | &quot;BOOLEAN&quot; |
| INT64 | &quot;INT64&quot; |
| FLOAT64 | &quot;FLOAT64&quot; |
| UTF8 | &quot;UTF8&quot; |
| BINARY | &quot;BINARY&quot; |
| DECIMAL | &quot;DECIMAL&quot; |



