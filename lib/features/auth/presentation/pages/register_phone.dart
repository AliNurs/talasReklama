import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class RegisterPhone extends StatefulWidget {
  const RegisterPhone({super.key});

  @override
  State<RegisterPhone> createState() => _RegisterPhoneState();
}

class _RegisterPhoneState extends State<RegisterPhone> {
  final TextEditingController phoneController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text('Registration Phone'),
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios_new_outlined),
      ),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthCodeSent) {
            context.go('/sms'); // Код кеткенде SMS баракчасына өтүү
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset('assets/images/1.jpg'),
            const SizedBox(height: 12),

            CustomTextfield(
              label: 'Номер телефона',
              hint: '+996',
              helperText: 'Укажите номер, привязанный к аккаунту',
              controller: phoneController,
            ),
            SizedBox(height: 80),
            CustomButton(
              text: 'Отправить код',
              onPressed: () {
                final phone = phoneController.text.trim();
                if (phone.isNotEmpty) {
                  context.read<AuthCubit>().sendCode(phone);
                }
              },
              backgroundColor: AppColors.gray,
              foregroundColor: AppColors.black,
            ),
          ],
        ),
      ),
    );
  }
}
