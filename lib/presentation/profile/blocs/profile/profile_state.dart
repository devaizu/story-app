import '../../../../data/models/user_model.dart';

sealed class ProfileState {
  const ProfileState();
}

class ProfileStateInitial extends ProfileState {
  const ProfileStateInitial();
}

class ProfileStateLoading extends ProfileState {
  const ProfileStateLoading();
}

class ProfileStateSuccess extends ProfileState {
  final UserModel user;
  const ProfileStateSuccess(this.user);
}

class ProfileStateError extends ProfileState {
  final String message;
  const ProfileStateError(this.message);
}
