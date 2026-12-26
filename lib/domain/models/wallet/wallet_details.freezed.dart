part of 'wallet_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WalletDetails {

 String get address;
/// Create a copy of WalletDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletDetailsCopyWith<WalletDetails> get copyWith => _$WalletDetailsCopyWithImpl<WalletDetails>(this as WalletDetails, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletDetails&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode => Object.hash(runtimeType,address);

@override
String toString() {
  return 'WalletDetails(address: $address)';
}


}

/// @nodoc
abstract mixin class $WalletDetailsCopyWith<$Res>  {
  factory $WalletDetailsCopyWith(WalletDetails value, $Res Function(WalletDetails) _then) = _$WalletDetailsCopyWithImpl;
@useResult
$Res call({
 String address
});




}
/// @nodoc
class _$WalletDetailsCopyWithImpl<$Res>
    implements $WalletDetailsCopyWith<$Res> {
  _$WalletDetailsCopyWithImpl(this._self, this._then);

  final WalletDetails _self;
  final $Res Function(WalletDetails) _then;

/// Create a copy of WalletDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = null,}) {
  return _then(_self.copyWith(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletDetails].
extension WalletDetailsPatterns on WalletDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletDetails value)  $default,){
final _that = this;
switch (_that) {
case _WalletDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletDetails value)?  $default,){
final _that = this;
switch (_that) {
case _WalletDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletDetails() when $default != null:
return $default(_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String address)  $default,) {final _that = this;
switch (_that) {
case _WalletDetails():
return $default(_that.address);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String address)?  $default,) {final _that = this;
switch (_that) {
case _WalletDetails() when $default != null:
return $default(_that.address);case _:
  return null;

}
}

}

/// @nodoc


class _WalletDetails implements WalletDetails {
  const _WalletDetails({required this.address});
  

@override final  String address;

/// Create a copy of WalletDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletDetailsCopyWith<_WalletDetails> get copyWith => __$WalletDetailsCopyWithImpl<_WalletDetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletDetails&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode => Object.hash(runtimeType,address);

@override
String toString() {
  return 'WalletDetails(address: $address)';
}


}

/// @nodoc
abstract mixin class _$WalletDetailsCopyWith<$Res> implements $WalletDetailsCopyWith<$Res> {
  factory _$WalletDetailsCopyWith(_WalletDetails value, $Res Function(_WalletDetails) _then) = __$WalletDetailsCopyWithImpl;
@override @useResult
$Res call({
 String address
});




}
/// @nodoc
class __$WalletDetailsCopyWithImpl<$Res>
    implements _$WalletDetailsCopyWith<$Res> {
  __$WalletDetailsCopyWithImpl(this._self, this._then);

  final _WalletDetails _self;
  final $Res Function(_WalletDetails) _then;

/// Create a copy of WalletDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = null,}) {
  return _then(_WalletDetails(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
