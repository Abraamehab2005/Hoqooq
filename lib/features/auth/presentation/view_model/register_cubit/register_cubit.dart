// register_cubit.dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hoqooq/core/errors/auth_exception.dart';
import 'package:hoqooq/features/auth/data/repos/auth_repo.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._authRepo) : super(const RegisterInitial());

  final AuthRepo _authRepo;

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const RegisterLoading());
    try {
      await _authRepo.register(name: name, email: email, password: password);
      if (isClosed) return;
      emit(const RegisterSuccess());
    } on AuthException catch (e) {
      if (isClosed) return;
      emit(RegisterFailure(e.error));
    } catch (_) {
      if (isClosed) return;
      emit(const RegisterFailure(AuthError.unknown));
    }
  }
}