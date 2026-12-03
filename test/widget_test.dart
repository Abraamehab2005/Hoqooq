import 'package:flutter_test/flutter_test.dart';
import 'package:hoqooq/core/errors/auth_exception.dart';
import 'package:hoqooq/features/auth/data/repos/fake_auth_repo.dart';
import 'package:hoqooq/features/auth/presentation/view_model/register_cubit/register_cubit.dart';

void main() {
  test('register succeeds with a new email', () async {
    final cubit = RegisterCubit(FakeAuthRepo());
    await cubit.register(name: 'Ahmed', email: 'a@b.com', password: '12345678');
    expect(cubit.state, const RegisterSuccess());
  });

  test('register fails when the email is taken', () async {
    final cubit = RegisterCubit(FakeAuthRepo());
    await cubit.register(
        name: 'Ahmed', email: 'taken@test.com', password: '12345678');
    expect(cubit.state, const RegisterFailure(AuthError.emailAlreadyInUse));
  });
}