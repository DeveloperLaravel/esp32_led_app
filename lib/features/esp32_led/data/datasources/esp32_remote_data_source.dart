import '../models/led_status_model.dart';

//هذه واجهة تحدد العمليات التي يجب أن يوفرها مصدر البيانات.
abstract interface class Esp32RemoteDataSource {
  Future<void> checkConnection({
    required String baseUrl,
  });

  Future<void> turnLedOn({
    required String baseUrl,
  });

  Future<void> turnLedOff({
    required String baseUrl,
  });

  Future<LedStatusModel> getLedStatus({
    required String baseUrl,
  });
}