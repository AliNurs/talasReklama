import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class PasswordReset extends StatefulWidget {
  const PasswordReset({super.key});

  @override
  State<PasswordReset> createState() => _PasswordResetState();
}

class _PasswordResetState extends State<PasswordReset> {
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
                    label: 'Новый пароль',
                    hint: 'Пароль123',
                    controller: TextEditingController(),
                    helperText: '',
                    errorText: '',
                  ),
                  CustomTextfield(
                    label: 'Повторите пароль',
                    hint: '********',
                    isPassword: true,
                
                    prefixIcon: Icons.lock,
                    controller: TextEditingController(),
                  ),
                  SizedBox(height: 200),

                  
                  CustomButton(
                    onPressed: () {
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   // SnackBar(
                      //   //   duration: Duration(seconds: 1),
                      //   //   content: Text(
                      //   //     '* We will send you a message to set or reset your new password',
                      //   //   ),
                      //   // ),
                      // );

                      Future.delayed(Duration(seconds: 1), () {
                        context.go('/home');
                      });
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
    );
  }
}
