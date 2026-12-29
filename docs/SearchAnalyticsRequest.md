

# SearchAnalyticsRequest

Field and table names are case-sensitive. Omit optional properties instead of sending null. Unknown and duplicate properties are rejected. Each matching combination of joined rows contributes independently to counts and totals.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**table** | **AnalyticsTable** |  |  |
|**alias** | **String** | Unique alias of up to 255 UTF-8 bytes. Defaults to the table name. |  [optional] |
|**result** | [**ResultEnum**](#ResultEnum) |  |  [optional] |
|**select** | **Set&lt;String&gt;** | Public columns or alias.column references. Omit for all authorized columns. An empty array returns only row identities. Count validates but ignores the projection. Aggregate and grouped queries omit select. |  [optional] |
|**joins** | [**List&lt;AnalyticsJoin&gt;**](AnalyticsJoin.md) | Ordered joins within this site. Use a distinct alias for each table occurrence. |  [optional] |
|**where** | [**AnalyticsFilter**](AnalyticsFilter.md) |  |  [optional] |
|**orderBy** | [**List&lt;AnalyticsSort&gt;**](AnalyticsSort.md) |  |  [optional] |
|**offset** | **String** | Decimal string from 0 to 9223372036854775807. Offset skips once and limit applies across pages. |  [optional] |
|**limit** | **String** | Decimal string from 0 to 9223372036854775807. Offset skips once and limit applies across pages. |  [optional] |
|**page** | [**AnalyticsPage**](AnalyticsPage.md) |  |  [optional] |
|**aggregates** | [**List&lt;AnalyticsAggregate&gt;**](AnalyticsAggregate.md) |  |  [optional] |
|**groupBy** | **Set&lt;String&gt;** |  |  [optional] |
|**having** | [**AnalyticsHaving**](AnalyticsHaving.md) |  |  [optional] |



## Enum: ResultEnum

| Name | Value |
|---- | -----|
| ROWS | &quot;rows&quot; |
| COUNT | &quot;count&quot; |
| AGGREGATE | &quot;aggregate&quot; |
| GROUPS | &quot;groups&quot; |



