import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entitties/led_status.dart';
import '../../domain/repositories/esp32_repository.dart';
import '../datasources/esp32_remote_data_source.dart';
import '../mappers/led_status_mapper.dart';
/*
الـRepository يقوم بثلاث مهام:

التحقق من عنوان IP.
استدعاء Data Source.
تحويل Exceptions إلى Failures.
 */
@LazySingleton(as: Esp32Repository)
class Esp32RepositoryImpl implements Esp32Repository {
  Esp32RepositoryImpl(this._remoteDataSource);

  final Esp32RemoteDataSource _remoteDataSource;

  @override
  Future<Result<void>> checkConnection(
    String ipAddress,
  ) async {
    final validation = _validateAndBuildUrl(ipAddress);

    if (validation case Error<String>()) {
      return Error(validation.failure);
    }

    final baseUrl = (validation as Success<String>).data;

    try {
      await _remoteDataSource.checkConnection(
        baseUrl: baseUrl,
      );

      return const Success(null);
    } catch (error) {
      return Error(_mapExceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> turnLedOn(
    String ipAddress,
  ) async {
    final validation = _validateAndBuildUrl(ipAddress);

    if (validation case Error<String>()) {
      return Error(validation.failure);
    }

    final baseUrl = (validation as Success<String>).data;

    try {
      await _remoteDataSource.turnLedOn(
        baseUrl: baseUrl,
      );

      return const Success(null);
    } catch (error) {
      return Error(_mapExceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> turnLedOff(
    String ipAddress,
  ) async {
    final validation = _validateAndBuildUrl(ipAddress);

    if (validation case Error<String>()) {
      return Error(validation.failure);
    }

    final baseUrl = (validation as Success<String>).data;

    try {
      await _remoteDataSource.turnLedOff(
        baseUrl: baseUrl,
      );

      return const Success(null);
    } catch (error) {
      return Error(_mapExceptionToFailure(error));
    }
  }

  @override
  Future<Result<LedStatus>> getLedStatus(
    String ipAddress,
  ) async {
    final validation = _validateAndBuildUrl(ipAddress);

    if (validation case Error<String>()) {
      return Error(validation.failure);
    }

    final baseUrl = (validation as Success<String>).data;

    try {
      final model =
          await _remoteDataSource.getLedStatus(
        baseUrl: baseUrl,
      );

      return Success(model.toDomain());
    } catch (error) {
      return Error(_mapExceptionToFailure(error));
    }
  }

  Result<String> _validateAndBuildUrl(
    String ipAddress,
  ) {
    final value = ipAddress.trim();

    if (value.isEmpty) {
      return const Error(
        Failure.validation(
          'يرجى إدخال عنوان IP الخاص بلوحة ESP32',
        ),
      );
    }

    final url = value.startsWith('http://') ||
            value.startsWith('https://')
        ? value
        : 'http://$value';

    final uri = Uri.tryParse(url);

    if (uri == null ||
        uri.host.isEmpty ||
        !uri.hasScheme) {
      return const Error(
        Failure.validation(
          'عنوان ESP32 غير صحيح',
        ),
      );
    }

    return Success(
      url.endsWith('/')
          ? url.substring(0, url.length - 1)
          : url,
    );
  }

  Failure _mapExceptionToFailure(
    Object error,
  ) {
    return switch (error) {
      ConnectionTimeoutException() =>
        Failure.timeout(error.message),
      NetworkException() =>
        Failure.network(error.message),
      InvalidResponseException() =>
        Failure.invalidResponse(error.message),
      ServerException() =>
        Failure.server(error.message),
      _ => Failure.unknown(
          'حدث خطأ غير متوقع: $error',
        ),
    };
  }
}