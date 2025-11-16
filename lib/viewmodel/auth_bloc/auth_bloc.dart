import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fake_online_store/viewmodel/auth_bloc/auth_event.dart';
import 'package:fake_online_store/viewmodel/auth_bloc/auth_state.dart';
import 'package:fake_online_store/repoistory/api_respository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiRepository api;

  AuthBloc(this.api) : super(AuthInitial()) {
    on<AuthButton>((event, emit) async {
      emit(AuthLoading());
      final token = await api.login(event.username, event.password);
      if (token != null) {
        emit(AuthSuccess(token));
      } else {
        emit(AuthFailure("Invalid Authentication!"));
      }
    });
  }
}
