import '../../domain/entitties/led_status.dart';
import '../models/led_status_model.dart';

/*
وظيفة Mapper هي التحويل:

LedStatusModel
      ↓
LedStatus

أي من كائن Data إلى كائن Domain.

مثال:

final model = LedStatusModel(led: 'on');

*/
extension LedStatusModelMapper on LedStatusModel {
  LedStatus toDomain() {
    return LedStatus(
      isOn: led == 'on',
    );
  }
}