import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_response.freezed.dart';
part 'chat_response.g.dart';

/// Model for API response with product information
@freezed
class ChatResponse with _$ChatResponse {
  const ChatResponse._();

  const factory ChatResponse({
    String? intent,
    required String message,
    int? conversationId,
    List<RequestedProduct>? requestedProducts,
    List<SuggestedProduct>? suggestedProducts,
    bool? needsAlternative,
    bool? readyToOrder,
    String? orderAction,
  }) = _ChatResponse;

  factory ChatResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatResponseFromJson(json);

  bool get hasProducts => 
      (requestedProducts != null && requestedProducts!.isNotEmpty) ||
      (suggestedProducts != null && suggestedProducts!.isNotEmpty);
  
  List<dynamic> get allProducts => [
    ...(requestedProducts ?? []),
    ...(suggestedProducts ?? []),
  ];
}

/// Model for requested product
@freezed
class RequestedProduct with _$RequestedProduct {
  const factory RequestedProduct({
    required String name,
    @Default(1) int quantity,
  }) = _RequestedProduct;

  factory RequestedProduct.fromJson(Map<String, dynamic> json) =>
      _$RequestedProductFromJson(json);
}

/// Model for suggested product from backend
@freezed
class SuggestedProduct with _$SuggestedProduct {
  const factory SuggestedProduct({
    required int id,
    required String name,
    required double price,
    required bool available,
    @Default(1) int quantity,
  }) = _SuggestedProduct;

  factory SuggestedProduct.fromJson(Map<String, dynamic> json) =>
      _$SuggestedProductFromJson(json);
}
