// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'esp32_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Esp32Params {

 String get ipAddress;
/// Create a copy of Esp32Params
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Esp32ParamsCopyWith<Esp32Params> get copyWith => _$Esp32ParamsCopyWithImpl<Esp32Params>(this as Esp32Params, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32Params&&(identical(other.ipAddress, ipAddress) || other.ipAddress == ipAddress));
}


@override
int get hashCode => Object.hash(runtimeType,ipAddress);

@override
String toString() {
  return 'Esp32Params(ipAddress: $ipAddress)';
}


}

/// @nodoc
abstract mixin class $Esp32ParamsCopyWith<$Res>  {
  factory $Esp32ParamsCopyWith(Esp32Params value, $Res Function(Esp32Params) _then) = _$Esp32ParamsCopyWithImpl;
@useResult
$Res call({
 String ipAddress
});




}
/// @nodoc
class _$Esp32ParamsCopyWithImpl<$Res>
    implements $Esp32ParamsCopyWith<$Res> {
  _$Esp32ParamsCopyWithImpl(this._self, this._then);

  final Esp32Params _self;
  final $Res Function(Esp32Params) _then;

/// Create a copy of Esp32Params
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ipAddress = null,}) {
  return _then(Esp32Params(
ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Esp32Params].
extension Esp32ParamsPatterns on Esp32Params {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Esp32Params value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Esp32Params() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Esp32Params value)  $default,){
final _that = this;
switch (_that) {
case _Esp32Params():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Esp32Params value)?  $default,){
final _that = this;
switch (_that) {
case _Esp32Params() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ipAddress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Esp32Params() when $default != null:
return $default(_that.ipAddress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ipAddress)  $default,) {final _that = this;
switch (_that) {
case _Esp32Params():
return $default(_that.ipAddress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ipAddress)?  $default,) {final _that = this;
switch (_that) {
case _Esp32Params() when $default != null:
return $default(_that.ipAddress);case _:
  return null;

}
}

}

/// @nodoc


class _Esp32Params implements Esp32Params {
  const _Esp32Params({required this.ipAddress});
  

@override final  String ipAddress;

/// Create a copy of Esp32Params
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Esp32ParamsCopyWith<_Esp32Params> get copyWith => __$Esp32ParamsCopyWithImpl<_Esp32Params>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Esp32Params&&(identical(other.ipAddress, ipAddress) || other.ipAddress == ipAddress));
}


@override
int get hashCode => Object.hash(runtimeType,ipAddress);

@override
String toString() {
  return 'Esp32Params(ipAddress: $ipAddress)';
}


}

/// @nodoc
abstract mixin class _$Esp32ParamsCopyWith<$Res> implements $Esp32ParamsCopyWith<$Res> {
  factory _$Esp32ParamsCopyWith(_Esp32Params value, $Res Function(_Esp32Params) _then) = __$Esp32ParamsCopyWithImpl;
@override @useResult
$Res call({
 String ipAddress
});




}
/// @nodoc
class __$Esp32ParamsCopyWithImpl<$Res>
    implements _$Esp32ParamsCopyWith<$Res> {
  __$Esp32ParamsCopyWithImpl(this._self, this._then);

  final _Esp32Params _self;
  final $Res Function(_Esp32Params) _then;

/// Create a copy of Esp32Params
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ipAddress = null,}) {
  return _then(_Esp32Params(
ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
