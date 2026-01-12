import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/auth_remote_datasource.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRemoteDatasource _datasource;

  LoginBloc(this._datasource) : super(const LoginStateInitial()) {
    on<Login>(_onLogin);
  }

  Future<void> _onLogin(Login event, Emitter<LoginState> emit) async {
    emit(const LoginStateLoading());

    final result = await _datasource.login(
      email: event.email,
      password: event.password,
    );

    result.fold(
      (error) => emit(LoginStateError(error)),
      (data) => emit(LoginStateSuccess(data)),
    );
  }
}
