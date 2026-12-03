part of 'register_cubit.dart';

sealed class RegisterState extends Equatable {
  const RegisterState();
  @override
  List<Object?> get props => [];
}

class RegisterInitial extends RegisterState { const RegisterInitial(); }
class RegisterLoading extends RegisterState { const RegisterLoading(); }
class RegisterSuccess extends RegisterState { const RegisterSuccess(); }

class RegisterFailure extends RegisterState {
  const RegisterFailure(this.error);
  final AuthError error;
  @override
  List<Object?> get props => [error];
}