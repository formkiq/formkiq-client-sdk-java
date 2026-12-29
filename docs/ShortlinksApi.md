# ShortlinksApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**addShortlink**](ShortlinksApi.md#addShortlink) | **POST** /shortlinks | Add shortlink |
| [**deleteShortlink**](ShortlinksApi.md#deleteShortlink) | **DELETE** /shortlinks/{slug} | Delete a short link |
| [**getShortlinks**](ShortlinksApi.md#getShortlinks) | **GET** /shortlinks | Get shortlinks |
| [**updateShortlink**](ShortlinksApi.md#updateShortlink) | **PATCH** /shortlinks/{slug} | Update a short link target |


<a id="addShortlink"></a>
# **addShortlink**
> AddShortlinkResponse addShortlink(addShortlinkRequest, siteId)

Add shortlink

Create a short link for exactly one target, either &#x60;targetUrl&#x60; or &#x60;document&#x60;. URL targets redirect anonymously from &#x60;/s/{slug}&#x60; to the stored URL. Document targets redirect from &#x60;/s/{slug}&#x60; to the Shortlinks API&#39;s &#x60;/s/documents/{slug}/url&#x60; endpoint, where the caller must supply a valid JWT. Creating a document link also requires read access to the specified document. The optional siteId query parameter selects the site for the short link and its document. Set document.versionKey to pin a document link to an exact version. Omit it or set it to null to resolve the latest version each time the link is used. The short-link record has an independent lifecycle: changes to or deletion of document metadata do not update or revoke the short link. Content delivery still depends on the target content or version remaining available.

### Example
```java
// Import classes:
import com.formkiq.client.invoker.ApiClient;
import com.formkiq.client.invoker.ApiException;
import com.formkiq.client.invoker.Configuration;
import com.formkiq.client.invoker.auth.*;
import com.formkiq.client.invoker.models.*;
import com.formkiq.client.api.ShortlinksApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://localhost");
    // Configure AWS Signature V4 authorization
    defaultClient.setAWS4Configuration("YOUR_ACCESS_KEY", "YOUR_SECRET_KEY", "REGION", "SERVICE")
    
    ShortlinksApi apiInstance = new ShortlinksApi(defaultClient);
    AddShortlinkRequest addShortlinkRequest = new AddShortlinkRequest(); // AddShortlinkRequest | 
    String siteId = "siteId_example"; // String | Site Identifier
    try {
      AddShortlinkResponse result = apiInstance.addShortlink(addShortlinkRequest, siteId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ShortlinksApi#addShortlink");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **addShortlinkRequest** | [**AddShortlinkRequest**](AddShortlinkRequest.md)|  | |
| **siteId** | **String**| Site Identifier | [optional] |

### Return type

[**AddShortlinkResponse**](AddShortlinkResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | 201 CREATED |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
| **400** | Invalid request. Supply exactly one of targetUrl or document. |  -  |

<a id="deleteShortlink"></a>
# **deleteShortlink**
> deleteShortlink(slug, siteId)

Delete a short link

Delete a short link by slug, including URL and document targets. Requires the Shortlinks Add-On Module and &#x60;DELETE_SHORTLINKS&#x60; on the link&#39;s site.

### Example
```java
// Import classes:
import com.formkiq.client.invoker.ApiClient;
import com.formkiq.client.invoker.ApiException;
import com.formkiq.client.invoker.Configuration;
import com.formkiq.client.invoker.auth.*;
import com.formkiq.client.invoker.models.*;
import com.formkiq.client.api.ShortlinksApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://localhost");
    // Configure AWS Signature V4 authorization
    defaultClient.setAWS4Configuration("YOUR_ACCESS_KEY", "YOUR_SECRET_KEY", "REGION", "SERVICE")
    
    ShortlinksApi apiInstance = new ShortlinksApi(defaultClient);
    String slug = "slug_example"; // String | Slug of the URL or document short link to delete.
    String siteId = "siteId_example"; // String | Site Identifier
    try {
      apiInstance.deleteShortlink(slug, siteId);
    } catch (ApiException e) {
      System.err.println("Exception when calling ShortlinksApi#deleteShortlink");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **slug** | **String**| Slug of the URL or document short link to delete. | |
| **siteId** | **String**| Site Identifier | [optional] |

### Return type

null (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | The short-link record was deleted. Further resolution returns 404. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
| **403** | The caller lacks permission to delete short links for the specified site. |  -  |
| **404** | The short link was not found for the specified site. |  -  |

<a id="getShortlinks"></a>
# **getShortlinks**
> GetShortlinksResponse getShortlinks(siteId, limit, next)

Get shortlinks

Return a page of short-link metadata for the selected site. Requires the Shortlinks Add-On Module and READ_SYSTEM_MANAGEMENT on that site. The optional siteId query parameter selects the site; limit and next control pagination. The limit defaults to 10 when omitted, nonnumeric, outside the supported integer range, or less than 1. Unrecognized or expired public next tokens are ignored, returning the first page of results. Listing short links does not resolve their targets or consume any uses. Stored targetUrl values are returned unchanged, including already signed URLs; listing does not generate a new target URL. Internal download details, database keys, and separate authorization bookkeeping fields are not returned.

### Example
```java
// Import classes:
import com.formkiq.client.invoker.ApiClient;
import com.formkiq.client.invoker.ApiException;
import com.formkiq.client.invoker.Configuration;
import com.formkiq.client.invoker.auth.*;
import com.formkiq.client.invoker.models.*;
import com.formkiq.client.api.ShortlinksApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://localhost");
    // Configure AWS Signature V4 authorization
    defaultClient.setAWS4Configuration("YOUR_ACCESS_KEY", "YOUR_SECRET_KEY", "REGION", "SERVICE")
    
    ShortlinksApi apiInstance = new ShortlinksApi(defaultClient);
    String siteId = "siteId_example"; // String | Site Identifier
    String limit = "10"; // String | Limit Results
    String next = "next_example"; // String | Next page of results token
    try {
      GetShortlinksResponse result = apiInstance.getShortlinks(siteId, limit, next);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ShortlinksApi#getShortlinks");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **siteId** | **String**| Site Identifier | [optional] |
| **limit** | **String**| Limit Results | [optional] [default to 10] |
| **next** | **String**| Next page of results token | [optional] |

### Return type

[**GetShortlinksResponse**](GetShortlinksResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | A page of short links for the selected site. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Target update responses use no-store. <br>  |
| **401** | Authentication is required. |  -  |
| **403** | The caller lacks READ_SYSTEM_MANAGEMENT on the selected site. |  -  |

<a id="updateShortlink"></a>
# **updateShortlink**
> AddShortlinkResponse updateShortlink(slug, updateShortlinkRequest, siteId)

Update a short link target

Change the target of an existing short link without changing its slug or URL. Requires the Shortlinks Add-On Module and WRITE_SHORTLINKS on the link&#39;s site. Updating a document target also requires read access to the resulting document, artifact, and version on that site.  Supply exactly one of targetUrl or document. Supplying targetUrl replaces any document target and resolves anonymously. Supplying document updates an existing document target or replaces a URL target; document targets require a valid JWT at /s/documents/{slug}/url, as with POST /shortlinks.  Supplying document replaces the whole document target. Always include documentId, even when it is unchanged. Include artifactId to select an artifact; omit it or set it to null to select the parent document. Include versionKey to pin an exact version; omit it or set it to null to follow the latest version. Omitted fields do not retain values from the previous document target.  The owning site, expiry, usage limit, and redemption count are unchanged. Updating the target does not renew the link or restore exhausted uses. Short links and documents have independent lifecycles. This operation changes only the short-link target; it does not modify the source document. Document metadata changes or deletion do not update or revoke the short-link record. Content delivery still depends on the target content or version being available.

### Example
```java
// Import classes:
import com.formkiq.client.invoker.ApiClient;
import com.formkiq.client.invoker.ApiException;
import com.formkiq.client.invoker.Configuration;
import com.formkiq.client.invoker.auth.*;
import com.formkiq.client.invoker.models.*;
import com.formkiq.client.api.ShortlinksApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://localhost");
    // Configure AWS Signature V4 authorization
    defaultClient.setAWS4Configuration("YOUR_ACCESS_KEY", "YOUR_SECRET_KEY", "REGION", "SERVICE")
    
    ShortlinksApi apiInstance = new ShortlinksApi(defaultClient);
    String slug = "slug_example"; // String | Slug of the short link to update.
    UpdateShortlinkRequest updateShortlinkRequest = new UpdateShortlinkRequest(); // UpdateShortlinkRequest | 
    String siteId = "siteId_example"; // String | Site Identifier
    try {
      AddShortlinkResponse result = apiInstance.updateShortlink(slug, updateShortlinkRequest, siteId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ShortlinksApi#updateShortlink");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **slug** | **String**| Slug of the short link to update. | |
| **updateShortlinkRequest** | [**UpdateShortlinkRequest**](UpdateShortlinkRequest.md)|  | |
| **siteId** | **String**| Site Identifier | [optional] |

### Return type

[**AddShortlinkResponse**](AddShortlinkResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The target was updated. The response contains the unchanged short URL and its resulting access mode. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Target update responses use no-store. <br>  |
| **400** | Invalid update. Supply exactly one of targetUrl or a complete document target containing documentId. |  -  |
| **401** | Authentication is required. |  -  |
| **403** | The caller lacks permission to update the link or access the resulting document target. |  -  |
| **404** | The short link was not found for the specified site, or the resulting document, artifact, or version was not found. |  -  |

