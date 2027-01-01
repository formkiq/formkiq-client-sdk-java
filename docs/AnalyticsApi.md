# AnalyticsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**searchAnalytics**](AnalyticsApi.md#searchAnalytics) | **POST** /analytics/search | Query documents, attributes and tags |


<a id="searchAnalytics"></a>
# **searchAnalytics**
> SearchAnalyticsResponse searchAnalytics(searchAnalyticsRequest, siteId, limit, next)

Query documents, attributes and tags

Search and aggregate indexed data for a site. Requires Exasift and READ_ANALYTICS. FormKiQ enforces site, document and field restrictions on every request. For rows, use limit for page size (default 10) and next to resume the same query and site. The request body limit caps total rows across pages.

### Example
```java
// Import classes:
import com.formkiq.client.invoker.ApiClient;
import com.formkiq.client.invoker.ApiException;
import com.formkiq.client.invoker.Configuration;
import com.formkiq.client.invoker.auth.*;
import com.formkiq.client.invoker.models.*;
import com.formkiq.client.api.AnalyticsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://localhost");
    // Configure AWS Signature V4 authorization
    defaultClient.setAWS4Configuration("YOUR_ACCESS_KEY", "YOUR_SECRET_KEY", "REGION", "SERVICE")
    
    AnalyticsApi apiInstance = new AnalyticsApi(defaultClient);
    SearchAnalyticsRequest searchAnalyticsRequest = new SearchAnalyticsRequest(); // SearchAnalyticsRequest | 
    String siteId = "siteId_example"; // String | Site Identifier
    String limit = "10"; // String | Limit Results
    String next = "next_example"; // String | Next page of results token
    try {
      SearchAnalyticsResponse result = apiInstance.searchAnalytics(searchAnalyticsRequest, siteId, limit, next);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AnalyticsApi#searchAnalytics");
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
| **searchAnalyticsRequest** | [**SearchAnalyticsRequest**](SearchAnalyticsRequest.md)|  | |
| **siteId** | **String**| Site Identifier | [optional] |
| **limit** | **String**| Limit Results | [optional] [default to 10] |
| **next** | **String**| Next page of results token | [optional] |

### Return type

[**SearchAnalyticsResponse**](SearchAnalyticsResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of rows or a complete count, aggregate or grouped result. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
| **400** | Invalid query, table, column, type, join or continuation. |  -  |
| **401** | Authentication required. |  -  |
| **403** | Missing permission, inaccessible data or a query whose access scope cannot be enforced. |  -  |
| **410** | Read deadline or continuation expired. |  -  |
| **413** | Request, result or sort key exceeds a configured limit. |  -  |
| **429** | Request or concurrency limit reached. |  -  |
| **500** | Internal error processing the query. |  -  |
| **503** | A referenced table is uninitialized, ingestion is impaired or storage is unavailable. |  -  |
| **504** | Gateway timeout. |  -  |

