import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.white,
       appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text('Забыли пароль?'),
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios_new_outlined),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset('assets/images/1.jpg'),
          const SizedBox(height: 12),

              CustomTextfield(
                label: 'Номер телефона',
                hint: '+996',
                helperText: 'Укажите номер, привязанный к аккаунту',
                controller: TextEditingController(),
              ),
              SizedBox(height: 80),
              CustomButton(text: 'Отправить код', 
              onPressed: (){
                context.go('/sms');
              },
               backgroundColor:AppColors.gray, 
               foregroundColor: AppColors.black)
        ],
      ),
    );
  }
}