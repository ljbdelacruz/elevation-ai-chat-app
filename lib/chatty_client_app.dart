library chatty_client_app;

export 'src/widgets/chat_widget.dart';
export 'src/models/chat_message.dart';
export 'src/models/chat_response.dart';
export 'src/services/api_service.dart';
export 'src/services/storage_service.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'src/services/storage_service.dart';
import 'src/utils/web_url_parser.dart' if (dart.library.io) 'src/utils/web_url_parser_stub.dart';

/// Main entry point for the Chatty Client App package
/// 
/// This class provides static methods to configure the chat app
/// with integration key and partner customer ID
class ChattyClientApp {
  static bool _dotenvInitialized = false;

  /// Initialize dotenv (call this before using the package)
  /// This is optional but recommended for web apps using .env files
  static Future<void> initialize() async {
    if (!_dotenvInitialized) {
      try {
        await dotenv.load(fileName: '.env');
        _dotenvInitialized = true;
      } catch (e) {
        // .env file not found or couldn't be loaded, continue without it
        _dotenvInitialized = true;
      }
    }
  }
  /// Configure the chat app with integration key and partner customer ID
  /// 
  /// This method should be called before using the chat widget
  /// The configuration will be stored in local storage
  /// If baseUrl is not provided, it will try to fetch from .env file
  static Future<void> configure({
    required String integrationKey,
    required String partnerCustomerId,
    String? baseUrl,
  }) async {
    // Ensure dotenv is initialized
    await initialize();
    
    await StorageService.setIntegrationKey(integrationKey);
    await StorageService.setPartnerCustomerId(partnerCustomerId);
    
    // If baseUrl is provided, use it
    if (baseUrl != null) {
      await StorageService.setBaseUrl(baseUrl);
    } else {
      // Try to get baseUrl from .env file
      final envBaseUrl = WebUrlParser.getBaseUrlFromEnv();
      if (envBaseUrl != null) {
        await StorageService.setBaseUrl(envBaseUrl);
      }
    }
  }

  /// Initialize from URL parameters (web only)
  /// 
  /// This method will attempt to read configuration from URL query parameters
  /// and .env file. Useful for web deployments where configuration is passed via URL.
  /// 
  /// For web: baseUrl will be fetched from URL params or .env file (BASE_URL)
  /// 
  /// Supported parameters:
  /// - integrationKey or integration_key
  /// - partnerCustomerId, partner_customer_id, customerId, or customer_id
  /// - baseUrl, base_url, apiUrl, or api_url (optional, falls back to .env)
  static Future<bool> initializeFromUrl() async {
    // Initialize dotenv first
    await initialize();
    
    final integrationKey = WebUrlParser.getIntegrationKeyFromUrl();
    final partnerCustomerId = WebUrlParser.getPartnerCustomerIdFromUrl();
    final baseUrl = WebUrlParser.getBaseUrlFromUrl();

    if (integrationKey != null && partnerCustomerId != null) {
      await configure(
        integrationKey: integrationKey,
        partnerCustomerId: partnerCustomerId,
        baseUrl: baseUrl,
      );
      return true;
    }

    return false;
  }

  /// Clear all stored configuration
  static Future<void> clearConfiguration() async {
    await StorageService.clearConfiguration();
  }

  /// Get current integration key from storage
  static Future<String?> getIntegrationKey() async {
    return await StorageService.getIntegrationKey();
  }

  /// Get current partner customer ID from storage
  static Future<String?> getPartnerCustomerId() async {
    return await StorageService.getPartnerCustomerId();
  }

  /// Get current base URL from storage
  static Future<String?> getBaseUrl() async {
    return await StorageService.getBaseUrl();
  }
}
