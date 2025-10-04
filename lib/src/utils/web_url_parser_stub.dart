/// Stub implementation for non-web platforms
class WebUrlParser {
  /// Get a query parameter from the current URL (web only)
  static String? getQueryParameter(String paramName) {
    return null;
  }

  /// Get integration key from URL parameters
  static String? getIntegrationKeyFromUrl() {
    return null;
  }

  /// Get partner customer ID from URL parameters
  static String? getPartnerCustomerIdFromUrl() {
    return null;
  }

  /// Get base URL from URL parameters
  static String? getBaseUrlFromUrl() {
    return null;
  }

  /// Get base URL from .env file only
  static String? getBaseUrlFromEnv() {
    return null;
  }
}
