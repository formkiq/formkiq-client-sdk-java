

# Shortlink

Short-link management metadata. Stored targetUrl values may be signed and are returned unchanged. Internal download details, database keys, and separate authorization bookkeeping fields are not returned.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**slug** | **String** | Short-link slug. |  |
|**url** | **String** | Short URL used to resolve this link. |  |
|**targetUrl** | **String** | Stored target URL, returned unchanged even when already signed. Omitted when no target URL is stored. |  [optional] |
|**document** | [**ShortlinkDocumentTarget**](ShortlinkDocumentTarget.md) |  |  [optional] |
|**access** | [**AccessEnum**](#AccessEnum) | Whether redemption is public or requires authentication. |  |
|**insertedDate** | **OffsetDateTime** | UTC timestamp when the short link was created. |  |
|**expiresAt** | **OffsetDateTime** | UTC expiration timestamp. Omitted when the link has no configured expiration. |  [optional] |
|**maxUses** | **Integer** | Maximum number of successful redemptions. Omitted when uses are unlimited. |  [optional] |
|**useCount** | **Long** | Number of successful redemptions recorded for a usage-limited link. Omitted when no usage counter is maintained. |  [optional] |



## Enum: AccessEnum

| Name | Value |
|---- | -----|
| AUTHENTICATED | &quot;authenticated&quot; |
| PUBLIC | &quot;public&quot; |



