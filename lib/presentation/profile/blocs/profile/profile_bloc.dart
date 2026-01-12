import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/auth_remote_datasource.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AuthRemoteDatasource _datasource;

  ProfileBloc(this._datasource) : super(const ProfileStateInitial()) {
    on<GetProfile>(_onGetProfile);
  }

  Future<void> _onGetProfile(
    GetProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileStateLoading());

    final result = await _datasource.getProfile();

    result.fold(
      (error) => emit(ProfileStateError(error)),
      (user) => emit(ProfileStateSuccess(user)),
    );
  }
}
