import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isPasswordError = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomTextfield(
            label: 'Email',
            hint: 'example@gmail.com',
            controller: emailController, helperText: '', errorText: '',
          ),
          CustomTextfield(
            label: 'Password',
            hint: '********',
            controller: passwordController,
            isPassword: true, helperText: '', errorText: '',
          ),
          SizedBox(height: 40),
          CustomButton(text: 'Enter', 
          onPressed: (){
            context.go('/home');
          }, 
          backgroundColor: Colors.amber, foregroundColor: Colors.black87),
        ],
      ),
    );
  }
}
