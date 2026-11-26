

# DocumentShortlink

Slug and access mode returned when a short link is created. URL targets use public access and document targets require authentication.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**slug** | **String** | Slug of the issued link. Use it to revoke the link. |  |
|**access** | [**AccessEnum**](#AccessEnum) |  |  |



## Enum: AccessEnum

| Name | Value |
|---- | -----|
| AUTHENTICATED | &quot;authenticated&quot; |
| PUBLIC | &quot;public&quot; |



