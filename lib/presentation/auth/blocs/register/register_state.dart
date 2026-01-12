import '../../../../data/models/auth_response_model.dart';

sealed class RegisterState {
  const RegisterState();
}

class RegisterStateInitial extends RegisterState {
  const RegisterStateInitial();
}

class RegisterStateLoading extends RegisterState {
  const RegisterStateLoading();
}

class RegisterStateSuccess extends RegisterState {
  final AuthResponseModel data;
  const RegisterStateSuccess(this.data);
}

class RegisterStateError extends RegisterState {
  final String message;
  const RegisterStateError(this.message);
}
