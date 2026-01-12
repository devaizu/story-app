import '../../../../data/models/auth_response_model.dart';

sealed class LoginState {
  const LoginState();
}

class LoginStateInitial extends LoginState {
  const LoginStateInitial();
}

class LoginStateLoading extends LoginState {
  const LoginStateLoading();
}

class LoginStateSuccess extends LoginState {
  final AuthResponseModel data;
  const LoginStateSuccess(this.data);
}

class LoginStateError extends LoginState {
  final String message;
  const LoginStateError(this.message);
}
