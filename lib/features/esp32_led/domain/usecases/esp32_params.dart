import 'package:freezed_annotation/freezed_annotation.dart';

part 'esp32_params.freezed.dart';

@freezed
abstract class Esp32Params with _$Esp32Params {
  const factory Esp32Params({
    required String ipAddress,
  }) = _Esp32Params;
}