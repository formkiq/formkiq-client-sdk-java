

# ShortlinkDocumentTarget

Document identity within the request's selected site, resolved after authentication. Mutually exclusive with targetUrl. An omitted or null versionKey resolves the latest version; a supplied versionKey pins an exact version.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**documentId** | **String** | Document identifier. |  |
|**artifactId** | **String** | Optional artifact identifier. Omit or set to null to select the parent document. |  [optional] |
|**versionKey** | **String** | Optional document version key. Supply a key to resolve that exact version. Omit or set to null to resolve the latest version of the selected document or artifact. |  [optional] |



