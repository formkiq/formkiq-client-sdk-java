

# NotificationTestErrorResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**status** | [**StatusEnum**](#StatusEnum) | FAILED indicates a known failure. UNKNOWN means submission could not be confirmed. |  |
|**errorCode** | **String** | Machine-readable failure code |  |
|**message** | **String** | Diagnostic information suitable for a site administrator |  |
|**smtpResponseCode** | **Integer** | Numeric SMTP rejection code when available |  [optional] |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| FAILED | &quot;FAILED&quot; |
| UNKNOWN | &quot;UNKNOWN&quot; |



