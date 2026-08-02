// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'esp32_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Esp32Event {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32Event);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Esp32Event()';
}


}

/// @nodoc
class $Esp32EventCopyWith<$Res>  {
$Esp32EventCopyWith(Esp32Event _, $Res Function(Esp32Event) __);
}


/// Adds pattern-matching-related methods to [Esp32Event].
extension Esp32EventPatterns on Esp32Event {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Esp32IpChanged value)?  ipChanged,TResult Function( Esp32ConnectionChecked value)?  connectionChecked,TResult Function( Esp32LedTurnedOn value)?  ledTurnedOn,TResult Function( Esp32LedTurnedOff value)?  ledTurnedOff,TResult Function( Esp32StatusRequested value)?  statusRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Esp32IpChanged() when ipChanged != null:
return ipChanged(_that);case Esp32ConnectionChecked() when connectionChecked != null:
return connectionChecked(_that);case Esp32LedTurnedOn() when ledTurnedOn != null:
return ledTurnedOn(_that);case Esp32LedTurnedOff() when ledTurnedOff != null:
return ledTurnedOff(_that);case Esp32StatusRequested() when statusRequested != null:
return statusRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Esp32IpChanged value)  ipChanged,required TResult Function( Esp32ConnectionChecked value)  connectionChecked,required TResult Function( Esp32LedTurnedOn value)  ledTurnedOn,required TResult Function( Esp32LedTurnedOff value)  ledTurnedOff,required TResult Function( Esp32StatusRequested value)  statusRequested,}){
final _that = this;
switch (_that) {
case Esp32IpChanged():
return ipChanged(_that);case Esp32ConnectionChecked():
return connectionChecked(_that);case Esp32LedTurnedOn():
return ledTurnedOn(_that);case Esp32LedTurnedOff():
return ledTurnedOff(_that);case Esp32StatusRequested():
return statusRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Esp32IpChanged value)?  ipChanged,TResult? Function( Esp32ConnectionChecked value)?  connectionChecked,TResult? Function( Esp32LedTurnedOn value)?  ledTurnedOn,TResult? Function( Esp32LedTurnedOff value)?  ledTurnedOff,TResult? Function( Esp32StatusRequested value)?  statusRequested,}){
final _that = this;
switch (_that) {
case Esp32IpChanged() when ipChanged != null:
return ipChanged(_that);case Esp32ConnectionChecked() when connectionChecked != null:
return connectionChecked(_that);case Esp32LedTurnedOn() when ledTurnedOn != null:
return ledTurnedOn(_that);case Esp32LedTurnedOff() when ledTurnedOff != null:
return ledTurnedOff(_that);case Esp32StatusRequested() when statusRequested != null:
return statusRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String ipAddress)?  ipChanged,TResult Function()?  connectionChecked,TResult Function()?  ledTurnedOn,TResult Function()?  ledTurnedOff,TResult Function()?  statusRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Esp32IpChanged() when ipChanged != null:
return ipChanged(_that.ipAddress);case Esp32ConnectionChecked() when connectionChecked != null:
return connectionChecked();case Esp32LedTurnedOn() when ledTurnedOn != null:
return ledTurnedOn();case Esp32LedTurnedOff() when ledTurnedOff != null:
return ledTurnedOff();case Esp32StatusRequested() when statusRequested != null:
return statusRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String ipAddress)  ipChanged,required TResult Function()  connectionChecked,required TResult Function()  ledTurnedOn,required TResult Function()  ledTurnedOff,required TResult Function()  statusRequested,}) {final _that = this;
switch (_that) {
case Esp32IpChanged():
return ipChanged(_that.ipAddress);case Esp32ConnectionChecked():
return connectionChecked();case Esp32LedTurnedOn():
return ledTurnedOn();case Esp32LedTurnedOff():
return ledTurnedOff();case Esp32StatusRequested():
return statusRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String ipAddress)?  ipChanged,TResult? Function()?  connectionChecked,TResult? Function()?  ledTurnedOn,TResult? Function()?  ledTurnedOff,TResult? Function()?  statusRequested,}) {final _that = this;
switch (_that) {
case Esp32IpChanged() when ipChanged != null:
return ipChanged(_that.ipAddress);case Esp32ConnectionChecked() when connectionChecked != null:
return connectionChecked();case Esp32LedTurnedOn() when ledTurnedOn != null:
return ledTurnedOn();case Esp32LedTurnedOff() when ledTurnedOff != null:
return ledTurnedOff();case Esp32StatusRequested() when statusRequested != null:
return statusRequested();case _:
  return null;

}
}

}

/// @nodoc


class Esp32IpChanged implements Esp32Event {
  const Esp32IpChanged(this.ipAddress);
  

 final  String ipAddress;

/// Create a copy of Esp32Event
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Esp32IpChangedCopyWith<Esp32IpChanged> get copyWith => _$Esp32IpChangedCopyWithImpl<Esp32IpChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32IpChanged&&(identical(other.ipAddress, ipAddress) || other.ipAddress == ipAddress));
}


@override
int get hashCode => Object.hash(runtimeType,ipAddress);

@override
String toString() {
  return 'Esp32Event.ipChanged(ipAddress: $ipAddress)';
}


}

/// @nodoc
abstract mixin class $Esp32IpChangedCopyWith<$Res> implements $Esp32EventCopyWith<$Res> {
  factory $Esp32IpChangedCopyWith(Esp32IpChanged value, $Res Function(Esp32IpChanged) _then) = _$Esp32IpChangedCopyWithImpl;
@useResult
$Res call({
 String ipAddress
});




}
/// @nodoc
class _$Esp32IpChangedCopyWithImpl<$Res>
    implements $Esp32IpChangedCopyWith<$Res> {
  _$Esp32IpChangedCopyWithImpl(this._self, this._then);

  final Esp32IpChanged _self;
  final $Res Function(Esp32IpChanged) _then;

/// Create a copy of Esp32Event
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ipAddress = null,}) {
  return _then(Esp32IpChanged(
null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Esp32ConnectionChecked implements Esp32Event {
  const Esp32ConnectionChecked();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32ConnectionChecked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Esp32Event.connectionChecked()';
}


}




/// @nodoc


class Esp32LedTurnedOn implements Esp32Event {
  const Esp32LedTurnedOn();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32LedTurnedOn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Esp32Event.ledTurnedOn()';
}


}




/// @nodoc


class Esp32LedTurnedOff implements Esp32Event {
  const Esp32LedTurnedOff();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32LedTurnedOff);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Esp32Event.ledTurnedOff()';
}


}




/// @nodoc


class Esp32StatusRequested implements Esp32Event {
  const Esp32StatusRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32StatusRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Esp32Event.statusRequested()';
}


}




/// @nodoc
mixin _$Esp32State {

 String get ipAddress; bool get isLedOn; bool get isConnected; Esp32RequestStatus get status; String get message;
/// Create a copy of Esp32State
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Esp32StateCopyWith<Esp32State> get copyWith => _$Esp32StateCopyWithImpl<Esp32State>(this as Esp32State, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Esp32State&&(identical(other.ipAddress, ipAddress) || other.ipAddress == ipAddress)&&(identical(other.isLedOn, isLedOn) || other.isLedOn == isLedOn)&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,ipAddress,isLedOn,isConnected,status,message);

@override
String toString() {
  return 'Esp32State(ipAddress: $ipAddress, isLedOn: $isLedOn, isConnected: $isConnected, status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class $Esp32StateCopyWith<$Res>  {
  factory $Esp32StateCopyWith(Esp32State value, $Res Function(Esp32State) _then) = _$Esp32StateCopyWithImpl;
@useResult
$Res call({
 String ipAddress, bool isLedOn, bool isConnected, Esp32RequestStatus status, String message
});




}
/// @nodoc
class _$Esp32StateCopyWithImpl<$Res>
    implements $Esp32StateCopyWith<$Res> {
  _$Esp32StateCopyWithImpl(this._self, this._then);

  final Esp32State _self;
  final $Res Function(Esp32State) _then;

/// Create a copy of Esp32State
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ipAddress = null,Object? isLedOn = null,Object? isConnected = null,Object? status = null,Object? message = null,}) {
  return _then(Esp32State(
ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,isLedOn: null == isLedOn ? _self.isLedOn : isLedOn // ignore: cast_nullable_to_non_nullable
as bool,isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Esp32RequestStatus,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Esp32State].
extension Esp32StatePatterns on Esp32State {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Esp32State value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Esp32State() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Esp32State value)  $default,){
final _that = this;
switch (_that) {
case _Esp32State():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Esp32State value)?  $default,){
final _that = this;
switch (_that) {
case _Esp32State() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ipAddress,  bool isLedOn,  bool isConnected,  Esp32RequestStatus status,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Esp32State() when $default != null:
return $default(_that.ipAddress,_that.isLedOn,_that.isConnected,_that.status,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ipAddress,  bool isLedOn,  bool isConnected,  Esp32RequestStatus status,  String message)  $default,) {final _that = this;
switch (_that) {
case _Esp32State():
return $default(_that.ipAddress,_that.isLedOn,_that.isConnected,_that.status,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ipAddress,  bool isLedOn,  bool isConnected,  Esp32RequestStatus status,  String message)?  $default,) {final _that = this;
switch (_that) {
case _Esp32State() when $default != null:
return $default(_that.ipAddress,_that.isLedOn,_that.isConnected,_that.status,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Esp32State implements Esp32State {
  const _Esp32State({this.ipAddress = '10.162.170.123', this.isLedOn = false, this.isConnected = false, this.status = Esp32RequestStatus.initial, this.message = 'أدخل عنوان ESP32 ثم اضغط فحص الاتصال'});
  

@override@JsonKey() final  String ipAddress;
@override@JsonKey() final  bool isLedOn;
@override@JsonKey() final  bool isConnected;
@override@JsonKey() final  Esp32RequestStatus status;
@override@JsonKey() final  String message;

/// Create a copy of Esp32State
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Esp32StateCopyWith<_Esp32State> get copyWith => __$Esp32StateCopyWithImpl<_Esp32State>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Esp32State&&(identical(other.ipAddress, ipAddress) || other.ipAddress == ipAddress)&&(identical(other.isLedOn, isLedOn) || other.isLedOn == isLedOn)&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,ipAddress,isLedOn,isConnected,status,message);

@override
String toString() {
  return 'Esp32State(ipAddress: $ipAddress, isLedOn: $isLedOn, isConnected: $isConnected, status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class _$Esp32StateCopyWith<$Res> implements $Esp32StateCopyWith<$Res> {
  factory _$Esp32StateCopyWith(_Esp32State value, $Res Function(_Esp32State) _then) = __$Esp32StateCopyWithImpl;
@override @useResult
$Res call({
 String ipAddress, bool isLedOn, bool isConnected, Esp32RequestStatus status, String message
});




}
/// @nodoc
class __$Esp32StateCopyWithImpl<$Res>
    implements _$Esp32StateCopyWith<$Res> {
  __$Esp32StateCopyWithImpl(this._self, this._then);

  final _Esp32State _self;
  final $Res Function(_Esp32State) _then;

/// Create a copy of Esp32State
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ipAddress = null,Object? isLedOn = null,Object? isConnected = null,Object? status = null,Object? message = null,}) {
  return _then(_Esp32State(
ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,isLedOn: null == isLedOn ? _self.isLedOn : isLedOn // ignore: cast_nullable_to_non_nullable
as bool,isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Esp32RequestStatus,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
