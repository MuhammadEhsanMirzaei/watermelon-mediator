import 'exceptions.dart';

class MediatorException implements Exception {
  factory MediatorException(MediatorExceptionType type, String message) =>
      _MediatorException(type: type, message: message);
}

class _MediatorException implements MediatorException {
  _MediatorException({required this.type, required String message})
      : message = 'Exception: $message';

  final MediatorExceptionType type;
  final String message;
}
