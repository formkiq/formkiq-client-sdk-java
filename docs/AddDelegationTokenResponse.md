

# AddDelegationTokenResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**headerName** | **String** |  |  [optional] |
|**delegationToken** | **String** | Signed version 2 token bound to its issuer. Send it in the x-formkiq-delegation-token request header. |  [optional] |
|**expiresAt** | **OffsetDateTime** | Signed UTC expiration time. The token is invalid at or after this instant. |  [optional] |



