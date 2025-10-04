// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChatResponse _$ChatResponseFromJson(Map<String, dynamic> json) {
  return _ChatResponse.fromJson(json);
}

/// @nodoc
mixin _$ChatResponse {
  String? get intent => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  int? get conversationId => throw _privateConstructorUsedError;
  List<RequestedProduct>? get requestedProducts =>
      throw _privateConstructorUsedError;
  List<SuggestedProduct>? get suggestedProducts =>
      throw _privateConstructorUsedError;
  bool? get needsAlternative => throw _privateConstructorUsedError;
  bool? get readyToOrder => throw _privateConstructorUsedError;
  String? get orderAction => throw _privateConstructorUsedError;

  /// Serializes this ChatResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChatResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatResponseCopyWith<ChatResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatResponseCopyWith<$Res> {
  factory $ChatResponseCopyWith(
    ChatResponse value,
    $Res Function(ChatResponse) then,
  ) = _$ChatResponseCopyWithImpl<$Res, ChatResponse>;
  @useResult
  $Res call({
    String? intent,
    String message,
    int? conversationId,
    List<RequestedProduct>? requestedProducts,
    List<SuggestedProduct>? suggestedProducts,
    bool? needsAlternative,
    bool? readyToOrder,
    String? orderAction,
  });
}

/// @nodoc
class _$ChatResponseCopyWithImpl<$Res, $Val extends ChatResponse>
    implements $ChatResponseCopyWith<$Res> {
  _$ChatResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? intent = freezed,
    Object? message = null,
    Object? conversationId = freezed,
    Object? requestedProducts = freezed,
    Object? suggestedProducts = freezed,
    Object? needsAlternative = freezed,
    Object? readyToOrder = freezed,
    Object? orderAction = freezed,
  }) {
    return _then(
      _value.copyWith(
            intent:
                freezed == intent
                    ? _value.intent
                    : intent // ignore: cast_nullable_to_non_nullable
                        as String?,
            message:
                null == message
                    ? _value.message
                    : message // ignore: cast_nullable_to_non_nullable
                        as String,
            conversationId:
                freezed == conversationId
                    ? _value.conversationId
                    : conversationId // ignore: cast_nullable_to_non_nullable
                        as int?,
            requestedProducts:
                freezed == requestedProducts
                    ? _value.requestedProducts
                    : requestedProducts // ignore: cast_nullable_to_non_nullable
                        as List<RequestedProduct>?,
            suggestedProducts:
                freezed == suggestedProducts
                    ? _value.suggestedProducts
                    : suggestedProducts // ignore: cast_nullable_to_non_nullable
                        as List<SuggestedProduct>?,
            needsAlternative:
                freezed == needsAlternative
                    ? _value.needsAlternative
                    : needsAlternative // ignore: cast_nullable_to_non_nullable
                        as bool?,
            readyToOrder:
                freezed == readyToOrder
                    ? _value.readyToOrder
                    : readyToOrder // ignore: cast_nullable_to_non_nullable
                        as bool?,
            orderAction:
                freezed == orderAction
                    ? _value.orderAction
                    : orderAction // ignore: cast_nullable_to_non_nullable
                        as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChatResponseImplCopyWith<$Res>
    implements $ChatResponseCopyWith<$Res> {
  factory _$$ChatResponseImplCopyWith(
    _$ChatResponseImpl value,
    $Res Function(_$ChatResponseImpl) then,
  ) = __$$ChatResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? intent,
    String message,
    int? conversationId,
    List<RequestedProduct>? requestedProducts,
    List<SuggestedProduct>? suggestedProducts,
    bool? needsAlternative,
    bool? readyToOrder,
    String? orderAction,
  });
}

/// @nodoc
class __$$ChatResponseImplCopyWithImpl<$Res>
    extends _$ChatResponseCopyWithImpl<$Res, _$ChatResponseImpl>
    implements _$$ChatResponseImplCopyWith<$Res> {
  __$$ChatResponseImplCopyWithImpl(
    _$ChatResponseImpl _value,
    $Res Function(_$ChatResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? intent = freezed,
    Object? message = null,
    Object? conversationId = freezed,
    Object? requestedProducts = freezed,
    Object? suggestedProducts = freezed,
    Object? needsAlternative = freezed,
    Object? readyToOrder = freezed,
    Object? orderAction = freezed,
  }) {
    return _then(
      _$ChatResponseImpl(
        intent:
            freezed == intent
                ? _value.intent
                : intent // ignore: cast_nullable_to_non_nullable
                    as String?,
        message:
            null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                    as String,
        conversationId:
            freezed == conversationId
                ? _value.conversationId
                : conversationId // ignore: cast_nullable_to_non_nullable
                    as int?,
        requestedProducts:
            freezed == requestedProducts
                ? _value._requestedProducts
                : requestedProducts // ignore: cast_nullable_to_non_nullable
                    as List<RequestedProduct>?,
        suggestedProducts:
            freezed == suggestedProducts
                ? _value._suggestedProducts
                : suggestedProducts // ignore: cast_nullable_to_non_nullable
                    as List<SuggestedProduct>?,
        needsAlternative:
            freezed == needsAlternative
                ? _value.needsAlternative
                : needsAlternative // ignore: cast_nullable_to_non_nullable
                    as bool?,
        readyToOrder:
            freezed == readyToOrder
                ? _value.readyToOrder
                : readyToOrder // ignore: cast_nullable_to_non_nullable
                    as bool?,
        orderAction:
            freezed == orderAction
                ? _value.orderAction
                : orderAction // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatResponseImpl extends _ChatResponse {
  const _$ChatResponseImpl({
    this.intent,
    required this.message,
    this.conversationId,
    final List<RequestedProduct>? requestedProducts,
    final List<SuggestedProduct>? suggestedProducts,
    this.needsAlternative,
    this.readyToOrder,
    this.orderAction,
  }) : _requestedProducts = requestedProducts,
       _suggestedProducts = suggestedProducts,
       super._();

  factory _$ChatResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatResponseImplFromJson(json);

  @override
  final String? intent;
  @override
  final String message;
  @override
  final int? conversationId;
  final List<RequestedProduct>? _requestedProducts;
  @override
  List<RequestedProduct>? get requestedProducts {
    final value = _requestedProducts;
    if (value == null) return null;
    if (_requestedProducts is EqualUnmodifiableListView)
      return _requestedProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<SuggestedProduct>? _suggestedProducts;
  @override
  List<SuggestedProduct>? get suggestedProducts {
    final value = _suggestedProducts;
    if (value == null) return null;
    if (_suggestedProducts is EqualUnmodifiableListView)
      return _suggestedProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? needsAlternative;
  @override
  final bool? readyToOrder;
  @override
  final String? orderAction;

  @override
  String toString() {
    return 'ChatResponse(intent: $intent, message: $message, conversationId: $conversationId, requestedProducts: $requestedProducts, suggestedProducts: $suggestedProducts, needsAlternative: $needsAlternative, readyToOrder: $readyToOrder, orderAction: $orderAction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatResponseImpl &&
            (identical(other.intent, intent) || other.intent == intent) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            const DeepCollectionEquality().equals(
              other._requestedProducts,
              _requestedProducts,
            ) &&
            const DeepCollectionEquality().equals(
              other._suggestedProducts,
              _suggestedProducts,
            ) &&
            (identical(other.needsAlternative, needsAlternative) ||
                other.needsAlternative == needsAlternative) &&
            (identical(other.readyToOrder, readyToOrder) ||
                other.readyToOrder == readyToOrder) &&
            (identical(other.orderAction, orderAction) ||
                other.orderAction == orderAction));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    intent,
    message,
    conversationId,
    const DeepCollectionEquality().hash(_requestedProducts),
    const DeepCollectionEquality().hash(_suggestedProducts),
    needsAlternative,
    readyToOrder,
    orderAction,
  );

  /// Create a copy of ChatResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatResponseImplCopyWith<_$ChatResponseImpl> get copyWith =>
      __$$ChatResponseImplCopyWithImpl<_$ChatResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatResponseImplToJson(this);
  }
}

abstract class _ChatResponse extends ChatResponse {
  const factory _ChatResponse({
    final String? intent,
    required final String message,
    final int? conversationId,
    final List<RequestedProduct>? requestedProducts,
    final List<SuggestedProduct>? suggestedProducts,
    final bool? needsAlternative,
    final bool? readyToOrder,
    final String? orderAction,
  }) = _$ChatResponseImpl;
  const _ChatResponse._() : super._();

  factory _ChatResponse.fromJson(Map<String, dynamic> json) =
      _$ChatResponseImpl.fromJson;

  @override
  String? get intent;
  @override
  String get message;
  @override
  int? get conversationId;
  @override
  List<RequestedProduct>? get requestedProducts;
  @override
  List<SuggestedProduct>? get suggestedProducts;
  @override
  bool? get needsAlternative;
  @override
  bool? get readyToOrder;
  @override
  String? get orderAction;

  /// Create a copy of ChatResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatResponseImplCopyWith<_$ChatResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RequestedProduct _$RequestedProductFromJson(Map<String, dynamic> json) {
  return _RequestedProduct.fromJson(json);
}

/// @nodoc
mixin _$RequestedProduct {
  String get name => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  /// Serializes this RequestedProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RequestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RequestedProductCopyWith<RequestedProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequestedProductCopyWith<$Res> {
  factory $RequestedProductCopyWith(
    RequestedProduct value,
    $Res Function(RequestedProduct) then,
  ) = _$RequestedProductCopyWithImpl<$Res, RequestedProduct>;
  @useResult
  $Res call({String name, int quantity});
}

/// @nodoc
class _$RequestedProductCopyWithImpl<$Res, $Val extends RequestedProduct>
    implements $RequestedProductCopyWith<$Res> {
  _$RequestedProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RequestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? quantity = null}) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            quantity:
                null == quantity
                    ? _value.quantity
                    : quantity // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RequestedProductImplCopyWith<$Res>
    implements $RequestedProductCopyWith<$Res> {
  factory _$$RequestedProductImplCopyWith(
    _$RequestedProductImpl value,
    $Res Function(_$RequestedProductImpl) then,
  ) = __$$RequestedProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int quantity});
}

/// @nodoc
class __$$RequestedProductImplCopyWithImpl<$Res>
    extends _$RequestedProductCopyWithImpl<$Res, _$RequestedProductImpl>
    implements _$$RequestedProductImplCopyWith<$Res> {
  __$$RequestedProductImplCopyWithImpl(
    _$RequestedProductImpl _value,
    $Res Function(_$RequestedProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RequestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? quantity = null}) {
    return _then(
      _$RequestedProductImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        quantity:
            null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RequestedProductImpl implements _RequestedProduct {
  const _$RequestedProductImpl({required this.name, this.quantity = 1});

  factory _$RequestedProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequestedProductImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final int quantity;

  @override
  String toString() {
    return 'RequestedProduct(name: $name, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestedProductImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, quantity);

  /// Create a copy of RequestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestedProductImplCopyWith<_$RequestedProductImpl> get copyWith =>
      __$$RequestedProductImplCopyWithImpl<_$RequestedProductImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RequestedProductImplToJson(this);
  }
}

abstract class _RequestedProduct implements RequestedProduct {
  const factory _RequestedProduct({
    required final String name,
    final int quantity,
  }) = _$RequestedProductImpl;

  factory _RequestedProduct.fromJson(Map<String, dynamic> json) =
      _$RequestedProductImpl.fromJson;

  @override
  String get name;
  @override
  int get quantity;

  /// Create a copy of RequestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequestedProductImplCopyWith<_$RequestedProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SuggestedProduct _$SuggestedProductFromJson(Map<String, dynamic> json) {
  return _SuggestedProduct.fromJson(json);
}

/// @nodoc
mixin _$SuggestedProduct {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  bool get available => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  /// Serializes this SuggestedProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SuggestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SuggestedProductCopyWith<SuggestedProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SuggestedProductCopyWith<$Res> {
  factory $SuggestedProductCopyWith(
    SuggestedProduct value,
    $Res Function(SuggestedProduct) then,
  ) = _$SuggestedProductCopyWithImpl<$Res, SuggestedProduct>;
  @useResult
  $Res call({int id, String name, double price, bool available, int quantity});
}

/// @nodoc
class _$SuggestedProductCopyWithImpl<$Res, $Val extends SuggestedProduct>
    implements $SuggestedProductCopyWith<$Res> {
  _$SuggestedProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SuggestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? price = null,
    Object? available = null,
    Object? quantity = null,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as int,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            price:
                null == price
                    ? _value.price
                    : price // ignore: cast_nullable_to_non_nullable
                        as double,
            available:
                null == available
                    ? _value.available
                    : available // ignore: cast_nullable_to_non_nullable
                        as bool,
            quantity:
                null == quantity
                    ? _value.quantity
                    : quantity // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SuggestedProductImplCopyWith<$Res>
    implements $SuggestedProductCopyWith<$Res> {
  factory _$$SuggestedProductImplCopyWith(
    _$SuggestedProductImpl value,
    $Res Function(_$SuggestedProductImpl) then,
  ) = __$$SuggestedProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, double price, bool available, int quantity});
}

/// @nodoc
class __$$SuggestedProductImplCopyWithImpl<$Res>
    extends _$SuggestedProductCopyWithImpl<$Res, _$SuggestedProductImpl>
    implements _$$SuggestedProductImplCopyWith<$Res> {
  __$$SuggestedProductImplCopyWithImpl(
    _$SuggestedProductImpl _value,
    $Res Function(_$SuggestedProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SuggestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? price = null,
    Object? available = null,
    Object? quantity = null,
  }) {
    return _then(
      _$SuggestedProductImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as int,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        price:
            null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                    as double,
        available:
            null == available
                ? _value.available
                : available // ignore: cast_nullable_to_non_nullable
                    as bool,
        quantity:
            null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SuggestedProductImpl implements _SuggestedProduct {
  const _$SuggestedProductImpl({
    required this.id,
    required this.name,
    required this.price,
    required this.available,
    this.quantity = 1,
  });

  factory _$SuggestedProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$SuggestedProductImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final double price;
  @override
  final bool available;
  @override
  @JsonKey()
  final int quantity;

  @override
  String toString() {
    return 'SuggestedProduct(id: $id, name: $name, price: $price, available: $available, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuggestedProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.available, available) ||
                other.available == available) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, price, available, quantity);

  /// Create a copy of SuggestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SuggestedProductImplCopyWith<_$SuggestedProductImpl> get copyWith =>
      __$$SuggestedProductImplCopyWithImpl<_$SuggestedProductImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SuggestedProductImplToJson(this);
  }
}

abstract class _SuggestedProduct implements SuggestedProduct {
  const factory _SuggestedProduct({
    required final int id,
    required final String name,
    required final double price,
    required final bool available,
    final int quantity,
  }) = _$SuggestedProductImpl;

  factory _SuggestedProduct.fromJson(Map<String, dynamic> json) =
      _$SuggestedProductImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  double get price;
  @override
  bool get available;
  @override
  int get quantity;

  /// Create a copy of SuggestedProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SuggestedProductImplCopyWith<_$SuggestedProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
