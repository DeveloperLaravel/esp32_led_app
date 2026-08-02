import 'package:freezed_annotation/freezed_annotation.dart';

part 'led_status.freezed.dart';

/*
ا هو الكائن الذي تستخدمه طبقة Domain والـBLoC.

لا يعرف شيئًا عن:

JSON.
HTTP.
response.body.
ESP32 Server.

 */

@freezed
abstract class LedStatus with _$LedStatus {
  const factory LedStatus({
    required bool isOn,
  }) = _LedStatus;
}