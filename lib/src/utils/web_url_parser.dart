import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_dotenv/flutter_dotenv.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html show window;

/// Utility class to parse URL parameters on web platform
class WebUrlParser {
  /// Get a query parameter from the current URL (web only)
  static String? getQueryParameter(String paramName) {
    if (!kIsWeb) return null;
    
    try {
      final uri = Uri.parse(html.window.location.href);
      return uri.queryParameters[paramName];
    } catch (e) {
      return null;
    }
  }

  /// Get integration key from URL parameters
  static String? getIntegrationKeyFromUrl() {
    return getQueryParameter('integrationKey') ?? 
           getQueryParameter('integration_key');
  }

  /// Get partner customer ID from URL parameters
  static String? getPartnerCustomerIdFromUrl() {
    return getQueryParameter('partnerCustomerId') ?? 
           getQueryParameter('partner_customer_id') ??
           getQueryParameter('customerId') ??
           getQueryParameter('customer_id');
  }

  /// Get base URL from URL parameters or .env file
  /// Priority: URL parameter > .env file
  static String? getBaseUrlFromUrl() {
    // First try to get from URL parameters
    final urlBaseUrl = getQueryParameter('baseUrl') ?? 
                       getQueryParameter('base_url') ??
                       getQueryParameter('apiUrl') ??
                       getQueryParameter('api_url');
    
    if (urlBaseUrl != null) return urlBaseUrl;
    
    // Fall back to .env file
    return getBaseUrlFromEnv();
  }

  /// Get base URL from .env file only
  static String? getBaseUrlFromEnv() {
    try {
      return dotenv.env['BASE_URL'];
    } catch (e) {
      return null;
    }
  }
}
