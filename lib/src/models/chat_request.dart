import 'package:freezed_annotation/freezed_annotation.dart';
import 'chat_response.dart';

part 'chat_request.freezed.dart';
part 'chat_request.g.dart';

/// Request model for sending messages to the chat API
@freezed
class ChatRequest with _$ChatRequest {
  const factory ChatRequest({
    required String integrationKey,
    required String partnerCustomerId,
    required String message,
    int? conversationId,
  }) = _ChatRequest;

  factory ChatRequest.fromJson(Map<String, dynamic> json) =>
      _$ChatRequestFromJson(json);
}

/// Request model for submitting orders
@freezed
class OrderRequest with _$OrderRequest {
  const factory OrderRequest({
    required String integrationKey,
    required String partnerCustomerId,
    required List<OrderItem> items,
    int? conversationId,
  }) = _OrderRequest;

  factory OrderRequest.fromJson(Map<String, dynamic> json) =>
      _$OrderRequestFromJson(json);
}

/// Order item model
@freezed
class OrderItem with _$OrderItem {
  const factory OrderItem({
    int? id,
    required String name,
    required int quantity,
    double? price,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);

  /// Create OrderItem from RequestedProduct
  factory OrderItem.fromRequestedProduct(RequestedProduct product) {
    return OrderItem(
      name: product.name,
      quantity: product.quantity,
    );
  }

  /// Create OrderItem from SuggestedProduct
  factory OrderItem.fromSuggestedProduct(SuggestedProduct product) {
    return OrderItem(
      id: product.id,
      name: product.name,
      quantity: product.quantity,
      price: product.price,
    );
  }
}
