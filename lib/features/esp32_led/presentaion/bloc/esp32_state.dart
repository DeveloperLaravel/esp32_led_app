part of 'esp32_bloc.dart';

/*
هنا وضعنا جميع بيانات الصفحة داخل State واحدة:

state.ipAddress
state.isLedOn
state.isConnected
state.status
state.message
 */
enum Esp32RequestStatus {
  initial,
  loading,
  success,
  failure,
}

@freezed
abstract class Esp32State with _$Esp32State {
  const factory Esp32State({
    @Default('10.162.170.123')
    String ipAddress,

    @Default(false)
    bool isLedOn,

    @Default(false)
    bool isConnected,

    @Default(Esp32RequestStatus.initial)
    Esp32RequestStatus status,

    @Default(
      'أدخل عنوان ESP32 ثم اضغط فحص الاتصال',
    )
    String message,
  }) = _Esp32State;
}