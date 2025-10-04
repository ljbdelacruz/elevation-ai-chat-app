// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatResponseImpl _$$ChatResponseImplFromJson(Map<String, dynamic> json) =>
    _$ChatResponseImpl(
      intent: json['intent'] as String?,
      message: json['message'] as String,
      conversationId: (json['conversationId'] as num?)?.toInt(),
      requestedProducts:
          (json['requestedProducts'] as List<dynamic>?)
              ?.map((e) => RequestedProduct.fromJson(e as Map<String, dynamic>))
              .toList(),
      suggestedProducts:
          (json['suggestedProducts'] as List<dynamic>?)
              ?.map((e) => SuggestedProduct.fromJson(e as Map<String, dynamic>))
              .toList(),
      needsAlternative: json['needsAlternative'] as bool?,
      readyToOrder: json['readyToOrder'] as bool?,
      orderAction: json['orderAction'] as String?,
    );

Map<String, dynamic> _$$ChatResponseImplToJson(_$ChatResponseImpl instance) =>
    <String, dynamic>{
      'intent': instance.intent,
      'message': instance.message,
      'conversationId': instance.conversationId,
      'requestedProducts': instance.requestedProducts,
      'suggestedProducts': instance.suggestedProducts,
      'needsAlternative': instance.needsAlternative,
      'readyToOrder': instance.readyToOrder,
      'orderAction': instance.orderAction,
    };

_$RequestedProductImpl _$$RequestedProductImplFromJson(
  Map<String, dynamic> json,
) => _$RequestedProductImpl(
  name: json['name'] as String,
  quantity: (json['quantity'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$$RequestedProductImplToJson(
  _$RequestedProductImpl instance,
) => <String, dynamic>{'name': instance.name, 'quantity': instance.quantity};

_$SuggestedProductImpl _$$SuggestedProductImplFromJson(
  Map<String, dynamic> json,
) => _$SuggestedProductImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  available: json['available'] as bool,
  quantity: (json['quantity'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$$SuggestedProductImplToJson(
  _$SuggestedProductImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'available': instance.available,
  'quantity': instance.quantity,
};
