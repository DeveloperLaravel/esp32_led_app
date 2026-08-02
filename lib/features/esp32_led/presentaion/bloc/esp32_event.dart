part of 'esp32_bloc.dart';
/*
الأحداث تمثل ما فعله المستخدم:

ipChanged
connectionChecked
ledTurnedOn
ledTurnedOff
statusRequested
 */

@freezed
sealed class Esp32Event with _$Esp32Event {
  const factory Esp32Event.ipChanged(
    String ipAddress,
  ) = Esp32IpChanged;

  const factory Esp32Event.connectionChecked() =
      Esp32ConnectionChecked;

  const factory Esp32Event.ledTurnedOn() =
      Esp32LedTurnedOn;

  const factory Esp32Event.ledTurnedOff() =
      Esp32LedTurnedOff;

  const factory Esp32Event.statusRequested() =
      Esp32StatusRequested;
}