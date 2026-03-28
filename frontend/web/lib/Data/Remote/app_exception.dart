import 'package:ops360/Utils/utils.dart';

class AppException implements Exception {
  final _message;
  final _prefix;

  AppException([this._message, this._prefix]);

  @override
  String toString() {
    return Utils.concatTwoWords(_prefix, _message, separator: ' ');
  }
}

class NetworkException extends AppException {
  NetworkException([String? super.message, String? super.prefix]);
}

class FetchDataException extends NetworkException {
  FetchDataException([String? message])
      : super(message, "Error During Communication: ");
}

class BadRequestException extends NetworkException {
  BadRequestException([message]) : super(message, "Invalid Request: ");
}

class UnauthorisedException extends NetworkException {
  UnauthorisedException([message]) : super(message, "Unauthorised Request: ");
}

class InvalidInputException extends AppException {
  InvalidInputException([String? message]) : super(message, "Invalid Input: ");
}

class ResultException extends AppException {
  ResultException([message]) : super(message, null);
}

class ValidationError {
  int code;
  String message;

  ValidationError(this.code, this.message);
}
