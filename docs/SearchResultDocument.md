

# SearchResultDocument


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**siteId** | **String** | Site Identifier |  [optional] |
|**path** | **String** | Path or Name of document |  [optional] |
|**width** | **String** | Document Content Width property |  [optional] |
|**height** | **String** | Document Content Height property |  [optional] |
|**deepLinkPath** | **String** | Path or Name of deep link |  [optional] |
|**resourceType** | **DocumentResourceType** |  |  [optional] |
|**insertedDate** | **String** | Inserted Timestamp |  [optional] |
|**lastModifiedDate** | **String** | Last Modified Timestamp |  [optional] |
|**folder** | **Boolean** | Is Result a Document Folder |  [optional] |
|**indexKey** | **String** | populated if search result are from an index |  [optional] |
|**checksum** | **String** | Document checksum, changes when document file changes |  [optional] |
|**checksumType** | **ChecksumType** |  |  [optional] |
|**documentId** | **String** | Document Identifier |  [optional] |
|**artifactId** | **String** | Document Artifact Identifier |  [optional] |
|**promotedArtifactId** | **String** | Promoted Artifact Identifier |  [optional] |
|**artifactCategory** | **String** | Document Artifact Category |  [optional] |
|**hasArtifacts** | **Boolean** | Whether the document has artifact documents |  [optional] |
|**contentType** | **String** | Document Content-Type |  [optional] |
|**userId** | **String** | User who added document |  [optional] |
|**contentLength** | **Integer** | Document size |  [optional] |
|**versionId** | **String** | Document version |  [optional] |
|**belongsToDocumentId** | **String** | Parent Document Identifier |  [optional] |
|**documents** | [**List&lt;ChildDocument&gt;**](ChildDocument.md) | Direct child documents from the selected site. Included when &#x60;POST /search&#x60; uses &#x60;includeChildDocuments&#x3D;true&#x60;. An empty array indicates that the result has no children in the selected site. |  [optional] |
|**matchedAttribute** | [**DocumentSearchMatchAttribute**](DocumentSearchMatchAttribute.md) |  |  [optional] |
|**matchedTag** | [**DocumentSearchMatchTag**](DocumentSearchMatchTag.md) |  |  [optional] |
|**matchedTags** | [**List&lt;DocumentSearchMatchTag&gt;**](DocumentSearchMatchTag.md) |  |  [optional] |
|**tags** | **Map&lt;String, Object&gt;** |  |  [optional] |
|**attributes** | [**Map&lt;String, SearchResultDocumentAttribute&gt;**](SearchResultDocumentAttribute.md) |  |  [optional] |
|**metadata** | [**List&lt;DocumentMetadata&gt;**](DocumentMetadata.md) | List of document Metadata |  [optional] |



