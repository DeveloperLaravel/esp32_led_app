import '../../../../core/error/result.dart';
import '../entitties/led_status.dart';
//هذه هي الاتفاقية التي تعتمد عليها Use Cases.
abstract interface class Esp32Repository {
  Future<Result<void>> checkConnection(String ipAddress);

  Future<Result<void>> turnLedOn(String ipAddress);

  Future<Result<void>> turnLedOff(String ipAddress);

  Future<Result<LedStatus>> getLedStatus(String ipAddress);
}