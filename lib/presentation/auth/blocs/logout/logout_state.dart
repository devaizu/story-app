sealed class LogoutState {
  const LogoutState();
}

class LogoutStateInitial extends LogoutState {
  const LogoutStateInitial();
}

class LogoutStateLoading extends LogoutState {
  const LogoutStateLoading();
}

class LogoutStateSuccess extends LogoutState {
  const LogoutStateSuccess();
}

class LogoutStateError extends LogoutState {
  final String message;
  const LogoutStateError(this.message);
}
