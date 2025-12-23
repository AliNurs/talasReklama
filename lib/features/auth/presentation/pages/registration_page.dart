import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text('Регистрация'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              CustomTextfield(
                label: 'Фамилия',
                hint: 'Введите фамилию',
                controller: TextEditingController(),
              ),

              const SizedBox(height: 12),

              CustomTextfield(
                label: 'Имя',
                hint: 'Введите имя',
                controller: TextEditingController(),
              ),

              const SizedBox(height: 12),

              CustomTextfield(
                label: 'Номер телефона',
                hint: '+996',
                controller: TextEditingController(),
              ),

              const SizedBox(height: 12),

              CustomTextfield(
                label: 'Пароль',
                hint: '********',
                isPassword: true,
                helperText: 'Минимум 8 символов, одна цифра и одна заглавная',
                prefixIcon: Icons.lock,
                controller: TextEditingController(),
              ),

              const SizedBox(height: 12),

              CustomTextfield(
                label: 'Повторите пароль',
                hint: '********',
                isPassword: true,
                prefixIcon: Icons.lock,
                controller: TextEditingController(),
              ),

              const SizedBox(height: 32),

              CustomButton(
                text: 'Зарегистрироваться',
                onPressed: () {
                  context.go('/main_nav_bar');
                },
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
              ),

              const SizedBox(height: 16),

              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'Уже есть аккаунт? ',
                    style: const TextStyle(color: Colors.black),
                    children: [
                      TextSpan(
                        text: 'Войти',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.go('/login');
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
  }
}
