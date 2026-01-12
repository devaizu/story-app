sealed class RegisterEvent {
  const RegisterEvent();
}

class Register extends RegisterEvent {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;

  const Register({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });
}
