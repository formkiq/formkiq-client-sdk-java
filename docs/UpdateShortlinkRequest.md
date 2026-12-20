

# UpdateShortlinkRequest

Supply exactly one of targetUrl or document. The selected target fully replaces the previous target; document requires documentId and omitted artifactId or versionKey select the parent document or latest version. The slug and owning site cannot be changed.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**targetUrl** | **String** | Replacement URL to redirect to anonymously. Mutually exclusive with document. |  [optional] |
|**document** | [**ShortlinkDocumentTarget**](ShortlinkDocumentTarget.md) |  |  [optional] |



