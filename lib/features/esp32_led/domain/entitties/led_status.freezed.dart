// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'led_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LedStatus {

 bool get isOn;
/// Create a copy of LedStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedStatusCopyWith<LedStatus> get copyWith => _$LedStatusCopyWithImpl<LedStatus>(this as LedStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedStatus&&(identical(other.isOn, isOn) || other.isOn == isOn));
}


@override
int get hashCode => Object.hash(runtimeType,isOn);

@override
String toString() {
  return 'LedStatus(isOn: $isOn)';
}


}

/// @nodoc
abstract mixin class $LedStatusCopyWith<$Res>  {
  factory $LedStatusCopyWith(LedStatus value, $Res Function(LedStatus) _then) = _$LedStatusCopyWithImpl;
@useResult
$Res call({
 bool isOn
});




}
/// @nodoc
class _$LedStatusCopyWithImpl<$Res>
    implements $LedStatusCopyWith<$Res> {
  _$LedStatusCopyWithImpl(this._self, this._then);

  final LedStatus _self;
  final $Res Function(LedStatus) _then;

/// Create a copy of LedStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOn = null,}) {
  return _then(LedStatus(
isOn: null == isOn ? _self.isOn : isOn // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LedStatus].
extension LedStatusPatterns on LedStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedStatus value)  $default,){
final _that = this;
switch (_that) {
case _LedStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedStatus value)?  $default,){
final _that = this;
switch (_that) {
case _LedStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedStatus() when $default != null:
return $default(_that.isOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOn)  $default,) {final _that = this;
switch (_that) {
case _LedStatus():
return $default(_that.isOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOn)?  $default,) {final _that = this;
switch (_that) {
case _LedStatus() when $default != null:
return $default(_that.isOn);case _:
  return null;

}
}

}

/// @nodoc


class _LedStatus implements LedStatus {
  const _LedStatus({required this.isOn});
  

@override final  bool isOn;

/// Create a copy of LedStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedStatusCopyWith<_LedStatus> get copyWith => __$LedStatusCopyWithImpl<_LedStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedStatus&&(identical(other.isOn, isOn) || other.isOn == isOn));
}


@override
int get hashCode => Object.hash(runtimeType,isOn);

@override
String toString() {
  return 'LedStatus(isOn: $isOn)';
}


}

/// @nodoc
abstract mixin class _$LedStatusCopyWith<$Res> implements $LedStatusCopyWith<$Res> {
  factory _$LedStatusCopyWith(_LedStatus value, $Res Function(_LedStatus) _then) = __$LedStatusCopyWithImpl;
@override @useResult
$Res call({
 bool isOn
});




}
/// @nodoc
class __$LedStatusCopyWithImpl<$Res>
    implements _$LedStatusCopyWith<$Res> {
  __$LedStatusCopyWithImpl(this._self, this._then);

  final _LedStatus _self;
  final $Res Function(_LedStatus) _then;

/// Create a copy of LedStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOn = null,}) {
  return _then(_LedStatus(
isOn: null == isOn ? _self.isOn : isOn // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
