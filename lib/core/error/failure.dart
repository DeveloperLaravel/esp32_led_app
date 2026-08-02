import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';


//سنستخدم Failure في طبقة Domain بدل رمي Exceptions إلى الـBLoC.

@freezed
sealed class Failure with _$Failure {
  const factory Failure.server(String message) = ServerFailure;

  const factory Failure.network(String message) = NetworkFailure;

  const factory Failure.timeout(String message) = TimeoutFailure;

  const factory Failure.invalidResponse(String message) =
      InvalidResponseFailure;

  const factory Failure.validation(String message) = ValidationFailure;

  const factory Failure.unknown(String message) = UnknownFailure;
}