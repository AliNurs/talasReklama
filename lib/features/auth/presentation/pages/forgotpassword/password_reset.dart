import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:talas_jarnama/injection_container.dart';

class PasswordReset extends StatefulWidget {
  const PasswordReset({super.key});

  @override
  State<PasswordReset> createState() => _PasswordResetState();
}

class _PasswordResetState extends State<PasswordReset> {
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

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
        appBar: AppBar(
          backgroundColor: AppColors.white,
          title: Text('Сброс пароля'),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              context.go('/forgotpasswordsendcode');
            },
            icon: Icon(Icons.arrow_back_ios_new_outlined),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    CustomTextfield(
                      label: 'Новый пароль',
                      hint: 'Пароль123',
                      controller: passwordController,
                      helperText: '',
                    ),
                    CustomTextfield(
                      label: 'Повторите пароль',
                      hint: '********',
                      isPassword: true,

                      prefixIcon: Icons.lock,
                      controller: confirmController,
                    ),
                    SizedBox(height: 200),

                    CustomButton(
                      onPressed: () async {
                        if (passwordController.text != confirmController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Пароли не совпадают'),
                            ),
                          );
                          return;
                        }

                        final phone = await sl<AuthLocalDataSource>()
                            .getPhone();

                        context.read<AuthCubit>().resetPassword(
                          phone!,
                          passwordController.text,
                        );
                      },
                      text: 'Сохранить новый пароль',
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
