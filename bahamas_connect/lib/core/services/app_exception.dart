

class AppException implements Exception {
  final _message;
  final _prefix;

  AppException([this._message, this._prefix]);

  @override
  String toString() {
    return '$_prefix $_message';
  }
}

class FetchDataException extends AppException {
  FetchDataException([String? message]) : super(message, 'error during communication');
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, 'Invalid request');
}

class UnAuthorisedException extends AppException {
  UnAuthorisedException([String? message]) : super(message, 'UnAuthorised request');
}

class ConflictException extends AppException {
  ConflictException([String? message]) : super(message, 'Conflict error');
}

class InvalidInputdException extends AppException {
  InvalidInputdException([String? message]) : super(message, 'InvalidInput request');
}
