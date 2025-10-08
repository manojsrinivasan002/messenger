class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}

class EmailAlreadyInUseException extends AuthException {
  EmailAlreadyInUseException() : super('Email already in use');
}

class UserNotFoundException extends AuthException {
  UserNotFoundException() : super('No user found with this email');
}

class WrongPasswordException extends AuthException {
  WrongPasswordException() : super('Wrong password');
}

class WeakPasswordException extends AuthException {
  WeakPasswordException() : super('Password is too weak');
}

class NetworkException extends AuthException {
  NetworkException() : super('Network error. Please check your connection');
}
