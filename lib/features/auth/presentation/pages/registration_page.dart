import 'package:flutter/material.dart';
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
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text('Create an \naccount'),
                  ),

                  const SizedBox(height: 30),

                  CustomTextfield(
                    label: 'user name',
                    hint: 'email',
                    controller: TextEditingController(),
                    prefixIcon: Icons.email,
                  ),

                  const SizedBox(height: 10),

                  CustomTextfield(
                    label: 'password',
                    hint: '**********',
                    controller: TextEditingController(),
                    prefixIcon: Icons.lock,
                    isPassword: true,
                  ),

                  const SizedBox(height: 10),

                  CustomTextfield(
                    label: 'confirm password',
                    hint: '**********',
                    controller: TextEditingController(),
                    prefixIcon: Icons.lock,
                    isPassword: true,
                  ),

                  const SizedBox(height: 30),

                  CustomButton(
                    text: 'Create Account',
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black87,
                    onPressed: () {
                      // context.go('/home');
                    },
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
