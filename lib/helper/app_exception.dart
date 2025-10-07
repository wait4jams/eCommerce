class AppException implements Exception {
  String errMsg;
  String title;

  AppException({required this.errMsg, required this.title});

  @override
  String toString() {
    return "$title : $errMsg";
  }
}

class NoInternetException extends AppException {
  String errMsg;

  NoInternetException(this.errMsg)
    : super(errMsg: errMsg, title: "No Internet");
}

class ServerException extends AppException {
  String errMsg;

  ServerException(this.errMsg) : super(errMsg: errMsg, title: "Server Error");
}

class TimeOutException extends AppException {
  String errMsg;

  TimeOutException(this.errMsg) : super(errMsg: errMsg, title: "Time Out");
}

class UnknownException extends AppException {
  String errMsg;

  UnknownException(this.errMsg) : super(errMsg: errMsg, title: "Unknown Error");
}

class UnAuthorizedException extends AppException {
  String errMsg;

  UnAuthorizedException(this.errMsg)
    : super(errMsg: errMsg, title: "Unauthorized");
}

class BadRequestException extends AppException {
  String errMsg;

  BadRequestException(this.errMsg)
    : super(errMsg: errMsg, title: "Bad Request");
}

class ForbiddenException extends AppException {
  String errMsg;

  ForbiddenException(this.errMsg) : super(errMsg: errMsg, title: "Forbidden");
}

class NotFoundException extends AppException {
  String errMsg;

  NotFoundException(this.errMsg) : super(errMsg: errMsg, title: "Not Found");
}

class MethodNotAllowedException extends AppException {
  String errMsg;

  MethodNotAllowedException(this.errMsg)
    : super(errMsg: errMsg, title: "Method Not Allowed");
}
