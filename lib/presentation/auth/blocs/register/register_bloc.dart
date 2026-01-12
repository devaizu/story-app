import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/datasources/auth_remote_datasource.dart';
import 'register_event.dart';
import 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthRemoteDatasource _datasource;

  RegisterBloc(this._datasource) : super(const RegisterStateInitial()) {
    on<Register>(_onRegister);
  }

  Future<void> _onRegister(Register event, Emitter<RegisterState> emit) async {
    emit(const RegisterStateLoading());

    final result = await _datasource.register(
      name: event.name,
      email: event.email,
      password: event.password,
      passwordConfirmation: event.passwordConfirmation,
    );

    result.fold(
      (error) => emit(RegisterStateError(error)),
      (data) => emit(RegisterStateSuccess(data)),
    );
  }
}
