import 'package:freezed_annotation/freezed_annotation.dart';

part 'led_status_model.freezed.dart';
/*
إذا أعاد ESP32:
{
  "led": "on"
}

سيصبح:
LedStatusModel(led: 'on')

 */
@freezed
abstract class LedStatusModel with _$LedStatusModel {
  const factory LedStatusModel({
    required String led,
  }) = _LedStatusModel;

  factory LedStatusModel.fromJson(Map<String, dynamic> json) {
    final value = json['led'];

    if (value == null) {
      throw const FormatException(
        'الحقل led غير موجود في استجابة ESP32',
      );
    }

    return LedStatusModel(
      led: value.toString().trim().toLowerCase(),
    );
  }
}