// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatRequestImpl _$$ChatRequestImplFromJson(Map<String, dynamic> json) =>
    _$ChatRequestImpl(
      integrationKey: json['integrationKey'] as String,
      partnerCustomerId: json['partnerCustomerId'] as String,
      message: json['message'] as String,
      conversationId: (json['conversationId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ChatRequestImplToJson(_$ChatRequestImpl instance) =>
    <String, dynamic>{
      'integrationKey': instance.integrationKey,
      'partnerCustomerId': instance.partnerCustomerId,
      'message': instance.message,
      'conversationId': instance.conversationId,
    };

_$OrderRequestImpl _$$OrderRequestImplFromJson(Map<String, dynamic> json) =>
    _$OrderRequestImpl(
      integrationKey: json['integrationKey'] as String,
      partnerCustomerId: json['partnerCustomerId'] as String,
      items:
          (json['items'] as List<dynamic>)
              .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
              .toList(),
      conversationId: (json['conversationId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$OrderRequestImplToJson(_$OrderRequestImpl instance) =>
    <String, dynamic>{
      'integrationKey': instance.integrationKey,
      'partnerCustomerId': instance.partnerCustomerId,
      'items': instance.items,
      'conversationId': instance.conversationId,
    };

_$OrderItemImpl _$$OrderItemImplFromJson(Map<String, dynamic> json) =>
    _$OrderItemImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toInt(),
      price: (json['price'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$OrderItemImplToJson(_$OrderItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantity': instance.quantity,
      'price': instance.price,
    };
