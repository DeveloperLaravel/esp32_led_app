import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../entitties/led_status.dart';
import '../repositories/esp32_repository.dart';
import 'esp32_params.dart';
/*
الأحداث تمثل ما فعله المستخدم:

ipChanged
connectionChecked
ledTurnedOn
ledTurnedOff
statusRequested

 */
@injectable
class GetLedStatus
    implements
        UseCase<Result<LedStatus>, Esp32Params> {
  GetLedStatus(this._repository);

  final Esp32Repository _repository;

  @override
  Future<Result<LedStatus>> call(
    Esp32Params params,
  ) {
    return _repository.getLedStatus(
      params.ipAddress,
    );
  }
}