/// Base class for all errors the UI knows how to show.
sealed class AppException implements Exception {
  const AppException();
}

/// No connection / timeout → «Verbindung fehlgeschlagen».
final class NetworkException extends AppException {
  const NetworkException();
}

/// Resource does not exist → «Fahrzeug nicht gefunden».
final class NotFoundException extends AppException {
  const NotFoundException();
}

/// Server answered with an error status.
final class ServerException extends AppException {
  const ServerException(this.statusCode);
  final int statusCode;
}

/// Response could not be parsed.
final class ParsingException extends AppException {
  const ParsingException(this.message);
  final String message;
}
