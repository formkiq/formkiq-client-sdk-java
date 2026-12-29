

# AnalyticsAggregate

Count without a column counts rows, otherwise it counts non-null values. Other operations require a column and ignore nulls. Sum and avg require a numeric column. INT64 sums and averages return DECIMAL strings.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**op** | [**OpEnum**](#OpEnum) |  |  |
|**as** | **String** | Unique output label up to 255 UTF-8 bytes. |  |
|**column** | **String** |  |  [optional] |



## Enum: OpEnum

| Name | Value |
|---- | -----|
| COUNT | &quot;count&quot; |
| SUM | &quot;sum&quot; |
| AVG | &quot;avg&quot; |
| MIN | &quot;min&quot; |
| MAX | &quot;max&quot; |
