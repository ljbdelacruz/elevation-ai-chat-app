import 'package:shared_preferences/shared_preferences.dart';

/// Service to handle local storage for integration key and partner customer ID
class StorageService {
  static const String _integrationKeyKey = 'chatty_integration_key';
  static const String _partnerCustomerIdKey = 'chatty_partner_customer_id';
  static const String _baseUrlKey = 'chatty_base_url';

  /// Save integration key to local storage
  static Future<void> setIntegrationKey(String integrationKey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_integrationKeyKey, integrationKey);
  }

  /// Get integration key from local storage
  static Future<String?> getIntegrationKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_integrationKeyKey);
  }

  /// Save partner customer ID to local storage
  static Future<void> setPartnerCustomerId(String partnerCustomerId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_partnerCustomerIdKey, partnerCustomerId);
  }

  /// Get partner customer ID from local storage
  static Future<String?> getPartnerCustomerId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_partnerCustomerIdKey);
  }

  /// Save base URL to local storage
  static Future<void> setBaseUrl(String baseUrl) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_baseUrlKey, baseUrl);
  }

  /// Get base URL from local storage
  static Future<String?> getBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_baseUrlKey);
  }

  /// Clear all stored configuration
  static Future<void> clearConfiguration() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_integrationKeyKey);
    await prefs.remove(_partnerCustomerIdKey);
    await prefs.remove(_baseUrlKey);
  }
}
