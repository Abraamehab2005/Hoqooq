import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hoqooq/core/services/service_locator.dart';
import 'package:hoqooq/features/auth/data/repos/auth_repo.dart';
import 'package:hoqooq/features/auth/presentation/view/widgets/register_view_body.dart';
import 'package:hoqooq/features/auth/presentation/view_model/register_cubit/register_cubit.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(getIt<AuthRepo>()),
      child: const RegisterViewBody(),
    );
  }
}
