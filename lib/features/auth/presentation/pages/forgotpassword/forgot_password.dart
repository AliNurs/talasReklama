import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthCodeSent) {
          context.go('/forgotpasswordsendcode');
        }

        if (state is AuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          title: Text('Забыли пароль?'),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              context.go('/entry');
            },
            icon: Icon(Icons.arrow_back_ios_new_outlined),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Image.asset('assets/images/1.jpg')),
              const SizedBox(height: 12),
          
              CustomTextfield(
                label: 'Номер телефона',
                hint: '996',
                
                controller: phoneController, isError: false, helperText: '',
              ),
              const SizedBox(height: 12),
             
              Text('Укажите номер, привязанный к аккаунту',style:AppTextStyles.body,textAlign: TextAlign.start,),
               Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: CustomButton(
                  text: 'Отправить код',
                  onPressed: () {
                    context.read<AuthCubit>().sendCode(phoneController.text);
                  },
                  backgroundColor: AppColors.gray,
                  foregroundColor: AppColors.mediumGrey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
