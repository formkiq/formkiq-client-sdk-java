

# AnalyticsFilter

Use one operator per node. Ranges require numeric columns. begins_with accepts UTF8. Both neq and not_in exclude null values. Use explicit null tests.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**eq** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**neq** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**gt** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**gte** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**lt** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**lte** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**beginsWith** | [**Map&lt;String, AnalyticsOperand&gt;**](AnalyticsOperand.md) | One column or alias.column reference mapped to its comparison value. |  [optional] |
|**in** | **Map&lt;String, List&lt;AnalyticsOperand&gt;&gt;** |  |  [optional] |
|**notIn** | **Map&lt;String, List&lt;AnalyticsOperand&gt;&gt;** |  |  [optional] |
|**isNull** | **String** |  |  [optional] |
|**isNotNull** | **String** |  |  [optional] |
|**and** | [**List&lt;AnalyticsFilter&gt;**](AnalyticsFilter.md) |  |  [optional] |
|**or** | [**List&lt;AnalyticsFilter&gt;**](AnalyticsFilter.md) |  |  [optional] |



