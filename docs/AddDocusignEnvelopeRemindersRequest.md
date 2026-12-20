

# AddDocusignEnvelopeRemindersRequest

Optional selection of one or more signers. Omit the body, send an empty object, or omit recipientIds or set it to null to remind all eligible recipients at the current routing step. Unknown properties, including singular recipientId, name, and email, are ignored and do not select recipients. For example, {\"recipientId\":\"1\"} requests an envelope-wide reminder. Invalid non-null recipientIds selections never trigger an envelope-level reminder.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**recipientIds** | [**Set&lt;AddDocusignEnvelopeRemindersRequestRecipientIdsInner&gt;**](AddDocusignEnvelopeRemindersRequestRecipientIdsInner.md) | Existing DocuSign signer IDs from recipients.signers[].recipientId in GET /esignature/docusign/{documentId}/envelopes/{envelopeId} for this same envelope. Strings are the recommended ID format. Numeric and boolean array entries are converted to strings before uniqueness and eligibility validation; for example, [1] selects signer \&quot;1\&quot; and [\&quot;1\&quot;, 1] is rejected as a duplicate selection. Every selected signer must be notification-eligible and awaiting action at the current routing step. The entire selection is validated before issuing a resend. Empty arrays, duplicate IDs after string conversion, and null, empty, whitespace-only, object, or array entries are invalid. Omit this property or set it to null for an envelope-level reminder. A null property is valid; null entries inside an array are invalid. |  [optional] |



