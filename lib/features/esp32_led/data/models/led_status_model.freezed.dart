// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'led_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LedStatusModel {

 String get led;
/// Create a copy of LedStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedStatusModelCopyWith<LedStatusModel> get copyWith => _$LedStatusModelCopyWithImpl<LedStatusModel>(this as LedStatusModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedStatusModel&&(identical(other.led, led) || other.led == led));
}


@override
int get hashCode => Object.hash(runtimeType,led);

@override
String toString() {
  return 'LedStatusModel(led: $led)';
}


}

/// @nodoc
abstract mixin class $LedStatusModelCopyWith<$Res>  {
  factory $LedStatusModelCopyWith(LedStatusModel value, $Res Function(LedStatusModel) _then) = _$LedStatusModelCopyWithImpl;
@useResult
$Res call({
 String led
});




}
/// @nodoc
class _$LedStatusModelCopyWithImpl<$Res>
    implements $LedStatusModelCopyWith<$Res> {
  _$LedStatusModelCopyWithImpl(this._self, this._then);

  final LedStatusModel _self;
  final $Res Function(LedStatusModel) _then;

/// Create a copy of LedStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? led = null,}) {
  return _then(LedStatusModel(
led: null == led ? _self.led : led // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LedStatusModel].
extension LedStatusModelPatterns on LedStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _LedStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _LedStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String led)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedStatusModel() when $default != null:
return $default(_that.led);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String led)  $default,) {final _that = this;
switch (_that) {
case _LedStatusModel():
return $default(_that.led);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String led)?  $default,) {final _that = this;
switch (_that) {
case _LedStatusModel() when $default != null:
return $default(_that.led);case _:
  return null;

}
}

}

/// @nodoc


class _LedStatusModel implements LedStatusModel {
  const _LedStatusModel({required this.led});
  

@override final  String led;

/// Create a copy of LedStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedStatusModelCopyWith<_LedStatusModel> get copyWith => __$LedStatusModelCopyWithImpl<_LedStatusModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedStatusModel&&(identical(other.led, led) || other.led == led));
}


@override
int get hashCode => Object.hash(runtimeType,led);

@override
String toString() {
  return 'LedStatusModel(led: $led)';
}


}

/// @nodoc
abstract mixin class _$LedStatusModelCopyWith<$Res> implements $LedStatusModelCopyWith<$Res> {
  factory _$LedStatusModelCopyWith(_LedStatusModel value, $Res Function(_LedStatusModel) _then) = __$LedStatusModelCopyWithImpl;
@override @useResult
$Res call({
 String led
});




}
/// @nodoc
class __$LedStatusModelCopyWithImpl<$Res>
    implements _$LedStatusModelCopyWith<$Res> {
  __$LedStatusModelCopyWithImpl(this._self, this._then);

  final _LedStatusModel _self;
  final $Res Function(_LedStatusModel) _then;

/// Create a copy of LedStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? led = null,}) {
  return _then(_LedStatusModel(
led: null == led ? _self.led : led // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
