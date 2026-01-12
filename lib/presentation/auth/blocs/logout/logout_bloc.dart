import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/auth_remote_datasource.dart';
import 'logout_event.dart';
import 'logout_state.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  final AuthRemoteDatasource _datasource;

  LogoutBloc(this._datasource) : super(const LogoutStateInitial()) {
    on<Logout>(_onLogout);
  }

  Future<void> _onLogout(Logout event, Emitter<LogoutState> emit) async {
    emit(const LogoutStateLoading());

    final result = await _datasource.logout();

    result.fold(
      (error) => emit(LogoutStateError(error)),
      (_) => emit(const LogoutStateSuccess()),
    );
  }
}
