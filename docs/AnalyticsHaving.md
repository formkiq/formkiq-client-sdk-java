

# AnalyticsHaving

Filter grouping keys and named aggregate results after aggregation. Each node has one operator. Combine comparisons using 'and' or 'or'.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**eq** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**neq** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**gt** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**gte** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**lt** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**lte** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**isNull** | **String** |  |  [optional] |
|**isNotNull** | **String** |  |  [optional] |
|**and** | [**List&lt;AnalyticsHaving&gt;**](AnalyticsHaving.md) |  |  [optional] |
|**or** | [**List&lt;AnalyticsHaving&gt;**](AnalyticsHaving.md) |  |  [optional] |



