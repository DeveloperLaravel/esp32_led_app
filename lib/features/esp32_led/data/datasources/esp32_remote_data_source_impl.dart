import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../models/led_status_model.dart';
import 'esp32_remote_data_source.dart';

//هذا هو المكان الوحيد الذي يعرف مكتبة http.
@LazySingleton(as: Esp32RemoteDataSource)
class Esp32RemoteDataSourceImpl
    implements Esp32RemoteDataSource {
  Esp32RemoteDataSourceImpl(this._client);

  final http.Client _client;

  static const Duration _timeout = Duration(seconds: 5);

  @override
  Future<void> checkConnection({
    required String baseUrl,
  }) async {
    await _sendCommand(
      baseUrl: baseUrl,
      path: '/',
    );
  }

  @override
  Future<void> turnLedOn({
    required String baseUrl,
  }) async {
    await _sendCommand(
      baseUrl: baseUrl,
      path: '/led/on',
    );
  }

  @override
  Future<void> turnLedOff({
    required String baseUrl,
  }) async {
    await _sendCommand(
      baseUrl: baseUrl,
      path: '/led/off',
    );
  }

  @override
  Future<LedStatusModel> getLedStatus({
    required String baseUrl,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/led/status');

      final response = await _client
          .get(uri)
          .timeout(_timeout);

      _validateResponse(response);

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw const InvalidResponseException(
          'استجابة ESP32 ليست JSON Object صالحًا',
        );
      }

      return LedStatusModel.fromJson(decoded);
    } on TimeoutException {
      throw const ConnectionTimeoutException(
        'انتهت مهلة الاتصال بلوحة ESP32',
      );
    } on SocketException {
      throw const NetworkException(
        'تعذر الوصول إلى ESP32. تحقق من الشبكة وعنوان IP',
      );
    } on FormatException catch (error) {
      throw InvalidResponseException(
        'استجابة ESP32 غير صحيحة: ${error.message}',
      );
    } on InvalidResponseException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (error) {
      throw ServerException(
        'حدث خطأ أثناء قراءة حالة اللمبة: $error',
      );
    }
  }

  Future<void> _sendCommand({
    required String baseUrl,
    required String path,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$path');

      final response = await _client
          .get(uri)
          .timeout(_timeout);

      _validateResponse(response);
    } on TimeoutException {
      throw const ConnectionTimeoutException(
        'انتهت مهلة الاتصال بلوحة ESP32',
      );
    } on SocketException {
      throw const NetworkException(
        'تعذر الوصول إلى ESP32. تحقق من الشبكة وعنوان IP',
      );
    } on ServerException {
      rethrow;
    } catch (error) {
      throw ServerException(
        'فشل تنفيذ أمر ESP32: $error',
      );
    }
  }

  void _validateResponse(http.Response response) {
    if (response.statusCode < 200 ||
        response.statusCode >= 300) {
      throw ServerException(
        'رمز استجابة ESP32: ${response.statusCode}',
      );
    }
  }
}