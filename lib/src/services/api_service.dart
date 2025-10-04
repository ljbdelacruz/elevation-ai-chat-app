import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../models/chat_request.dart';
import '../models/chat_response.dart';
import 'storage_service.dart';

/// Service to handle API calls to the chatty conversation endpoint
class ApiService {
  static const String defaultBaseUrl = 'http://localhost:3000';
  static Dio? _dio;
  static int? _currentConversationId;

  /// Get configured Dio instance with logger
  static Dio _getDio(String baseUrl) {
    if (_dio == null) {
      _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {
            'accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      );

      // Add pretty logger for debugging
      _dio!.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    } else {
      // Update base URL if changed
      _dio!.options.baseUrl = baseUrl;
    }

    return _dio!;
  }

  /// Send a message to the chatty conversation endpoint
  /// Returns a ChatResponse object with parsed data
  static Future<ChatResponse> sendMessage({
    required String message,
    String? integrationKey,
    String? partnerCustomerId,
    String? baseUrl,
  }) async {
    // Get values from storage if not provided
    final finalIntegrationKey = integrationKey ?? await StorageService.getIntegrationKey();
    final finalPartnerCustomerId = partnerCustomerId ?? await StorageService.getPartnerCustomerId();
    final finalBaseUrl = baseUrl ?? await StorageService.getBaseUrl() ?? defaultBaseUrl;

    if (finalIntegrationKey == null || finalIntegrationKey.isEmpty) {
      throw Exception('Integration key is required. Please configure it first.');
    }

    if (finalPartnerCustomerId == null || finalPartnerCustomerId.isEmpty) {
      throw Exception('Partner customer ID is required. Please configure it first.');
    }

    // Create request object
    final request = ChatRequest(
      integrationKey: finalIntegrationKey,
      partnerCustomerId: finalPartnerCustomerId,
      message: message,
      conversationId: _currentConversationId,
    );

    try {
      final dio = _getDio(finalBaseUrl);
      
      print('🚀 Sending request to: $finalBaseUrl/chatty/conversation');
      print('📦 Request: ${request.toJson()}');
      
      final response = await dio.post(
        '/chatty/conversation',
        data: request.toJson(),
      );

      print('✅ Response status: ${response.statusCode}');
      print('📥 Response data: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final chatResponse = ChatResponse.fromJson(response.data);
        
        // Store conversation ID for future requests
        if (chatResponse.conversationId != null) {
          _currentConversationId = chatResponse.conversationId;
        }
        
        // Clean up duplicate lines in message
        final cleanedMessage = _removeDuplicateLines(chatResponse.message);
        final cleanedResponse = chatResponse.copyWith(message: cleanedMessage);
        
        print('✅ Parsed ChatResponse successfully');
        print('📝 Message: $cleanedMessage');
        print('🛒 Has products: ${cleanedResponse.hasProducts}');
        print('📦 Requested: ${cleanedResponse.requestedProducts?.length ?? 0}');
        print('💡 Suggested: ${cleanedResponse.suggestedProducts?.length ?? 0}');
        
        return cleanedResponse;
      } else {
        throw Exception(
          'Failed to send message. Status: ${response.statusCode}, Body: ${response.data}',
        );
      }
    } on DioException catch (e) {
      print('❌ DioException: ${e.type}');
      print('❌ Error message: ${e.message}');
      print('❌ Response: ${e.response?.data}');
      
      if (e.type == DioExceptionType.connectionTimeout) {
        throw Exception('Connection timeout. Please check your network.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Receive timeout. Server took too long to respond.');
      } else if (e.type == DioExceptionType.badResponse) {
        throw Exception(
          'Server error: ${e.response?.statusCode} - ${e.response?.data}',
        );
      } else if (e.type == DioExceptionType.connectionError) {
        throw Exception('Connection error. Please check if the server is running at $finalBaseUrl');
      } else {
        throw Exception('Network error: ${e.message}');
      }
    } catch (e) {
      print('❌ Unexpected error: $e');
      throw Exception('Error sending message: $e');
    }
  }

  /// Submit an order with products
  static Future<ChatResponse> submitOrder({
    required List<dynamic> products,
    String? integrationKey,
    String? partnerCustomerId,
    String? baseUrl,
  }) async {
    // Convert products to order items
    final orderItems = products.map((p) {
      if (p is RequestedProduct) {
        return OrderItem.fromRequestedProduct(p);
      } else if (p is SuggestedProduct) {
        return OrderItem.fromSuggestedProduct(p);
      }
      throw Exception('Unknown product type');
    }).toList();

    // Create order message
    final orderMessage = 'I would like to order: ${orderItems.map((item) => '${item.quantity}x ${item.name}').join(', ')}';
    
    // Send as regular message
    return sendMessage(
      message: orderMessage,
      integrationKey: integrationKey,
      partnerCustomerId: partnerCustomerId,
      baseUrl: baseUrl,
    );
  }

  /// Clear conversation context
  static void clearConversation() {
    _currentConversationId = null;
  }

  /// Remove duplicate consecutive lines from message
  static String _removeDuplicateLines(String message) {
    final lines = message.split('\n');
    final uniqueLines = <String>[];
    String? previousLine;

    for (final line in lines) {
      final trimmedLine = line.trim();
      if (trimmedLine.isEmpty) {
        uniqueLines.add(line);
        previousLine = null;
        continue;
      }
      
      if (trimmedLine != previousLine) {
        uniqueLines.add(line);
        previousLine = trimmedLine;
      }
    }

    return uniqueLines.join('\n');
  }
}
