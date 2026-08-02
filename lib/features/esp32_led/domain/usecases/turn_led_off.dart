import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/esp32_repository.dart';
import 'esp32_params.dart';

@injectable
class TurnLedOff
    implements UseCase<Result<void>, Esp32Params> {
  TurnLedOff(this._repository);

  final Esp32Repository _repository;

  @override
  Future<Result<void>> call(
    Esp32Params params,
  ) {
    return _repository.turnLedOff(
      params.ipAddress,
    );
  }
}