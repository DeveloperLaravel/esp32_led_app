//هذه الأخطاء تستخدم داخل DataSource.

class ServerException implements Exception {
  const ServerException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ConnectionTimeoutException implements Exception {
  const ConnectionTimeoutException(this.message);

  final String message;

  @override
  String toString() => message;
}

class NetworkException implements Exception {
  const NetworkException(this.message);

  final String message;

  @override
  String toString() => message;
}

class InvalidResponseException implements Exception {
  const InvalidResponseException(this.message);

  final String message;

  @override
  String toString() => message;
}