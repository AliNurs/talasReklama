import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class EntryPage extends StatefulWidget {
  const EntryPage({super.key});

  @override
  State<EntryPage> createState() => _EntryPageState();
}

class _EntryPageState extends State<EntryPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    print("EntryPage found AuthCubit: ${cubit.hashCode}");
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: const Text('Вход'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => context.go('/auth_wrapper'),
          icon: const Icon(Icons.arrow_back_ios_new_outlined),
        ),
      ),
      body: SafeArea(
        child: Builder(
          builder: (BuildContext innerContext) {
            return BlocListener<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is AuthError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else if (state is AuthLoggedIn) {
                  context.go('/main_nav_bar');
                }
              },
              child: BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      left: 35,
                      top: 72,
                      right: 35,
                      bottom: 24,
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Stack(
                            children: [
                          
                              Align(
                                alignment: Alignment.center,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomTextfield(
                                      label: 'Номер телефона',
                                      hint: '996 ',
                                      controller: _phoneController,
                                      isError: false,
                                      helperText: '',
                                    ),
                                    const SizedBox(height: 16),
                                    CustomTextfield(
                                      label: 'Пароль',
                                      hint: '**********',
                                      isPassword: true,
                                      controller: _passwordController,
                                      isError: false,
                                      helperText: '',
                                    ),
                                  ],
                                ),
                              ),
                              Align(
                                alignment: Alignment(0, 1),
                                child: state is AuthLoading
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : SizedBox(
                                        width: double.infinity,
                                        child: CustomButton(
                                          onPressed: () {
                                            cubit.login(
                                              _phoneController.text.trim(),
                                              _passwordController.text.trim(),
                                            );
                                          },
                                          text: 'Войти',
                                          backgroundColor: AppColors.primary,
                                          foregroundColor: AppColors.white,
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ),

                        Column(
                          children: [
                            TextButton(
                              onPressed: () => context.go('/forgotpassword'),
                              child: const Text(
                                'Забыли пароль?',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        RichText(
                          text: TextSpan(
                            text: 'Нет аккаунта?   ',
                            style: const TextStyle(color: Colors.black),
                            children: [
                              TextSpan(
                                text: 'Регистрация',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    context.go('/registration');
                                  },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
