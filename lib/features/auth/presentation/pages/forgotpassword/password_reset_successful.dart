import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';

class PasswordResetSuccessful extends StatefulWidget {
  const PasswordResetSuccessful({super.key});

  @override
  State<PasswordResetSuccessful> createState() =>
      _PasswordResetSuccessfulState();
}

class _PasswordResetSuccessfulState extends State<PasswordResetSuccessful> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthPasswordResetSuccess) {
          context.go('/passwordresetsuccses');
        }

        if (state is AuthError) {
          context.go('/passwordreseterror');
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/image.png'),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'Пароль успешно\n сброшен',
                  style: AppTextStyles.h1,
                ),
              ),
              SizedBox(height: 260),
              CustomButton(
                text: 'Войти с новым паролем',
                onPressed: () {
                  context.go('/entry');
                },
                backgroundColor: AppColors.secondary,
                foregroundColor: AppColors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
