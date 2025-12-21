import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class EntryPage extends StatefulWidget {
  const EntryPage({super.key});

  @override
  State<EntryPage> createState() => _EntryPageState();
}

class _EntryPageState extends State<EntryPage> {
  bool isPasswordError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text('Вход'),
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios_new_outlined),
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
                    label: 'Номер телефона',
                    hint: '+996 ',
                    controller: TextEditingController(),
                    helperText: '',
                    errorText: '',
                  ),
                  CustomTextfield(
                    label: 'Пароль',
                    hint: '**********',
                    errorText: isPasswordError
                        ? 'Неверный пароль. Проверьте ваш пароль.'
                        : null,
                    prefixIcon: Icons.lock,
                    isPassword: true,
                    helperText:
                        'Минимум 8 символов, одна цифра и одна заглавная ',
                    controller: TextEditingController(),
                  ),
                  SizedBox(height: 200),

                  SizedBox(height: 20),
                  CustomButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: Duration(seconds: 1),
                          content: Text(
                            '* We will send you a message to set or reset your new password',
                          ),
                        ),
                      );

                      Future.delayed(Duration(seconds: 1), () {
                        context.go('/home');
                      });
                    },
                    text: 'Войти',
                    backgroundColor: AppColors.secondary,
                    foregroundColor: AppColors.white,
                  ),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        context.go('/sms');
                      },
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
                        text: 'Регистрация ',
                        style: const TextStyle(
                          color: AppColors.secondary,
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
        ),
      ),
    );
  }
}
