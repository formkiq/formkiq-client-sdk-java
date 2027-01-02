

# Activity


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**resource** | **String** | Resource of Activity |  [optional] |
|**type** | **String** | Type of Activity |  [optional] |
|**source** | **String** | The Source of the activity |  [optional] |
|**sourceIpAddress** | **String** | The Source IP address of the user |  [optional] |
|**message** | **String** | The activity message |  [optional] |
|**status** | **ActivityStatus** |  |  [optional] |
|**insertedDate** | **String** | Inserted Timestamp |  [optional] |
|**userId** | **String** | Effective user for the activity. For delegation, this is the represented user or the authenticated issuer when onBehalfOf is omitted. |  [optional] |
|**delegation** | [**ActivityDelegation**](ActivityDelegation.md) |  |  [optional] |
|**documentId** | **Object** | Document Identifier |  [optional] |
|**slug** | **String** | Slug of the document ShortLink created by this activity. |  [optional] |
|**versionKey** | **String** | Pinned document version selected when creating the document ShortLink, when applicable. |  [optional] |
|**artifactId** | **Object** | Document Artifact Identifier |  [optional] |
|**attributeKey** | **Object** | Document Attribute Key |  [optional] |
|**entityTypeId** | **String** | Entity Type Identifier |  [optional] |
|**entityId** | **String** | Entity Identifier |  [optional] |
|**apiKey** | **String** | API Key |  [optional] |
|**rulesetId** | **String** | Ruleset Identifier |  [optional] |
|**schema** | **String** | Schema Identifier |  [optional] |
|**mappingId** | **String** | Mapping Identifier |  [optional] |
|**classificationId** | **String** | Classification Identifier |  [optional] |
|**ruleId** | **String** | Ruleset Rule Identifier |  [optional] |
|**workflowId** | **String** | Workflow Identifier |  [optional] |
|**queueId** | **String** | Queue Identifier |  [optional] |
|**webhookId** | **String** | Webhook Identifier |  [optional] |
|**locale** | **String** | Locale Identifier |  [optional] |
|**controlPolicy** | **String** | Control Policy Type |  [optional] |
|**changes** | [**Map&lt;String, UserActivityChanges&gt;**](UserActivityChanges.md) |  |  [optional] |



