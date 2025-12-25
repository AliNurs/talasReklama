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
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                } else if (state is AuthLoggedIn) {
                  context.go('/main_nav_bar');
                }
              },
              child: BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextfield(
                              label: 'Номер телефона',
                              hint: '+996 ',
                              controller: _phoneController,
                            ),
                            CustomTextfield(
                              label: 'Пароль',
                              hint: '**********',
                              prefixIcon: Icons.lock,
                              isPassword: true,
                              controller: _passwordController,
                            ),
                            const SizedBox(height: 40),
                            state is AuthLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : CustomButton(
                                    onPressed: () {
                                      cubit.login(
                                        _phoneController.text.trim(),
                                        _passwordController.text.trim(),
                                      );
                                    },
                                    text: 'Войти',
                                    backgroundColor: AppColors.secondary,
                                    foregroundColor: AppColors.white,
                                  ),
                            const SizedBox(height: 20),
                            Center(
                              child: TextButton(
                                onPressed: () => context.go('/forgotpassword'),
                                child: const Text(
                                  'Забыли пароль?',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.secondary,
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: RichText(
                                text: TextSpan(
                                  text: 'Нет аккаунта?   ',
                                  style: const TextStyle(color: Colors.black),
                                  children: [
                                    TextSpan(
                                      text: 'Регистрация',
                                      style: const TextStyle(
                                        color: AppColors.secondary,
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
                            ),
                          ],
                        ),
                      ),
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
