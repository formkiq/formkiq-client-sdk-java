

# AdditionalDocusignConfig

A self-contained additional DocuSign account configuration. Credentials may match another configuration when that identity can access both accounts. Optional HMAC and callback settings apply only to this account.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**accountId** | **String** | Account identifier used to match an explicitly supplied accountId query parameter. It is optional for the default docusign configuration and required for each additionalDocusignAccounts entry. Setting this field alone does not override provider account discovery. Requests omitting accountId retain the default configuration and first-account behavior. |  |
|**environment** | **DocusignEnvironment** |  |  |
|**userId** | **String** | Docusign UserId |  |
|**integrationKey** | **String** | Docusign Integration Key or ClientId |  |
|**rsaPrivateKey** | **String** | Docusign Rsa Private Key |  |
|**hmacSignature** | **String** | Optional HMAC secret used to validate Docusign Connect event notifications. When configured, callbacks must include a matching Docusign HMAC signature. When omitted or empty, callbacks are processed without HMAC validation, including when connectUrl is configured. |  [optional] |
|**connectUrl** | **URI** | Public HTTPS URL that receives Docusign Connect event notifications. May be configured with or without hmacSignature. |  [optional] |



