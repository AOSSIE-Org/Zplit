part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionModel {

 String get id; String get fromUserPublicKey; String get toUserPublicKey; BigInt get amount; String get currency; TransactionStatus get status; String? get description; String? get tag; DateTime get createdAt; String? get senderSignature; String? get receiverSignature;
/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionModelCopyWith<TransactionModel> get copyWith => _$TransactionModelCopyWithImpl<TransactionModel>(this as TransactionModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.fromUserPublicKey, fromUserPublicKey) || other.fromUserPublicKey == fromUserPublicKey)&&(identical(other.toUserPublicKey, toUserPublicKey) || other.toUserPublicKey == toUserPublicKey)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.senderSignature, senderSignature) || other.senderSignature == senderSignature)&&(identical(other.receiverSignature, receiverSignature) || other.receiverSignature == receiverSignature));
}


@override
int get hashCode => Object.hash(runtimeType,id,fromUserPublicKey,toUserPublicKey,amount,currency,status,description,tag,createdAt,senderSignature,receiverSignature);

@override
String toString() {
  return 'TransactionModel(id: $id, fromUserPublicKey: $fromUserPublicKey, toUserPublicKey: $toUserPublicKey, amount: $amount, currency: $currency, status: $status, description: $description, tag: $tag, createdAt: $createdAt, senderSignature: $senderSignature, receiverSignature: $receiverSignature)';
}


}

/// @nodoc
abstract mixin class $TransactionModelCopyWith<$Res>  {
  factory $TransactionModelCopyWith(TransactionModel value, $Res Function(TransactionModel) _then) = _$TransactionModelCopyWithImpl;
@useResult
$Res call({
 String id, String fromUserPublicKey, String toUserPublicKey, BigInt amount, String currency, TransactionStatus status, String? description, String? tag, DateTime createdAt, String? senderSignature, String? receiverSignature
});




}
/// @nodoc
class _$TransactionModelCopyWithImpl<$Res>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._self, this._then);

  final TransactionModel _self;
  final $Res Function(TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fromUserPublicKey = null,Object? toUserPublicKey = null,Object? amount = null,Object? currency = null,Object? status = null,Object? description = freezed,Object? tag = freezed,Object? createdAt = null,Object? senderSignature = freezed,Object? receiverSignature = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromUserPublicKey: null == fromUserPublicKey ? _self.fromUserPublicKey : fromUserPublicKey // ignore: cast_nullable_to_non_nullable
as String,toUserPublicKey: null == toUserPublicKey ? _self.toUserPublicKey : toUserPublicKey // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as BigInt,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,senderSignature: freezed == senderSignature ? _self.senderSignature : senderSignature // ignore: cast_nullable_to_non_nullable
as String?,receiverSignature: freezed == receiverSignature ? _self.receiverSignature : receiverSignature // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionModel].
extension TransactionModelPatterns on TransactionModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionModel value)  $default,){
final _that = this;
switch (_that) {
case _TransactionModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionModel value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fromUserPublicKey,  String toUserPublicKey,  BigInt amount,  String currency,  TransactionStatus status,  String? description,  String? tag,  DateTime createdAt,  String? senderSignature,  String? receiverSignature)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.fromUserPublicKey,_that.toUserPublicKey,_that.amount,_that.currency,_that.status,_that.description,_that.tag,_that.createdAt,_that.senderSignature,_that.receiverSignature);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fromUserPublicKey,  String toUserPublicKey,  BigInt amount,  String currency,  TransactionStatus status,  String? description,  String? tag,  DateTime createdAt,  String? senderSignature,  String? receiverSignature)  $default,) {final _that = this;
switch (_that) {
case _TransactionModel():
return $default(_that.id,_that.fromUserPublicKey,_that.toUserPublicKey,_that.amount,_that.currency,_that.status,_that.description,_that.tag,_that.createdAt,_that.senderSignature,_that.receiverSignature);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fromUserPublicKey,  String toUserPublicKey,  BigInt amount,  String currency,  TransactionStatus status,  String? description,  String? tag,  DateTime createdAt,  String? senderSignature,  String? receiverSignature)?  $default,) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.fromUserPublicKey,_that.toUserPublicKey,_that.amount,_that.currency,_that.status,_that.description,_that.tag,_that.createdAt,_that.senderSignature,_that.receiverSignature);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionModel implements TransactionModel {
  const _TransactionModel({required this.id, required this.fromUserPublicKey, required this.toUserPublicKey, required this.amount, required this.currency, required this.status, this.description, this.tag, required this.createdAt, this.senderSignature, this.receiverSignature});
  

@override final  String id;
@override final  String fromUserPublicKey;
@override final  String toUserPublicKey;
@override final  BigInt amount;
@override final  String currency;
@override final  TransactionStatus status;
@override final  String? description;
@override final  String? tag;
@override final  DateTime createdAt;
@override final  String? senderSignature;
@override final  String? receiverSignature;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionModelCopyWith<_TransactionModel> get copyWith => __$TransactionModelCopyWithImpl<_TransactionModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.fromUserPublicKey, fromUserPublicKey) || other.fromUserPublicKey == fromUserPublicKey)&&(identical(other.toUserPublicKey, toUserPublicKey) || other.toUserPublicKey == toUserPublicKey)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.senderSignature, senderSignature) || other.senderSignature == senderSignature)&&(identical(other.receiverSignature, receiverSignature) || other.receiverSignature == receiverSignature));
}


@override
int get hashCode => Object.hash(runtimeType,id,fromUserPublicKey,toUserPublicKey,amount,currency,status,description,tag,createdAt,senderSignature,receiverSignature);

@override
String toString() {
  return 'TransactionModel(id: $id, fromUserPublicKey: $fromUserPublicKey, toUserPublicKey: $toUserPublicKey, amount: $amount, currency: $currency, status: $status, description: $description, tag: $tag, createdAt: $createdAt, senderSignature: $senderSignature, receiverSignature: $receiverSignature)';
}


}

/// @nodoc
abstract mixin class _$TransactionModelCopyWith<$Res> implements $TransactionModelCopyWith<$Res> {
  factory _$TransactionModelCopyWith(_TransactionModel value, $Res Function(_TransactionModel) _then) = __$TransactionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String fromUserPublicKey, String toUserPublicKey, BigInt amount, String currency, TransactionStatus status, String? description, String? tag, DateTime createdAt, String? senderSignature, String? receiverSignature
});




}
/// @nodoc
class __$TransactionModelCopyWithImpl<$Res>
    implements _$TransactionModelCopyWith<$Res> {
  __$TransactionModelCopyWithImpl(this._self, this._then);

  final _TransactionModel _self;
  final $Res Function(_TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fromUserPublicKey = null,Object? toUserPublicKey = null,Object? amount = null,Object? currency = null,Object? status = null,Object? description = freezed,Object? tag = freezed,Object? createdAt = null,Object? senderSignature = freezed,Object? receiverSignature = freezed,}) {
  return _then(_TransactionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromUserPublicKey: null == fromUserPublicKey ? _self.fromUserPublicKey : fromUserPublicKey // ignore: cast_nullable_to_non_nullable
as String,toUserPublicKey: null == toUserPublicKey ? _self.toUserPublicKey : toUserPublicKey // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as BigInt,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,senderSignature: freezed == senderSignature ? _self.senderSignature : senderSignature // ignore: cast_nullable_to_non_nullable
as String?,receiverSignature: freezed == receiverSignature ? _self.receiverSignature : receiverSignature // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
