import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/injection_container.dart';

class RegisterSendCode extends StatefulWidget {
  const RegisterSendCode({super.key});

  @override
  State<RegisterSendCode> createState() => _RegisterSendCodeState();
}

class _RegisterSendCodeState extends State<RegisterSendCode> {
  int seconds = 59;
  Timer? timer;
  final TextEditingController pinController = TextEditingController();
  final StreamController<ErrorAnimationType> errorController =
      StreamController<ErrorAnimationType>();
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (seconds == 0) {
        t.cancel();
      } else {
        setState(() {
          seconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    errorController.close();
    try {
      pinController.dispose();
    } catch (e) {
      debugPrint('Error disposing pinController: $e');
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) async {
        if (!mounted) return;

        if (state is AuthCodeVerified) {
          context.read<AuthCubit>().completeRegistration();
        }

        if (state is AuthLoggedIn) {
          context.go('/main_nav_bar');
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
          title: Text('Введите код из сообщений', textAlign: TextAlign.center),
          leading: IconButton(
            onPressed: () {
              context.go('/registration');
            },
            icon: Icon(Icons.arrow_back_ios_new_outlined),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FutureBuilder<String?>(
              future: sl<AuthLocalDataSource>().getPhone(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox();
                return Text(
                  'Мы отправили 6-значный код на ваш\nномер ${snapshot.data}',
                  textAlign: TextAlign.center,
                );
              },
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: PinCodeTextField(
                appContext: context,
                length: 6,
                controller: pinController,
                errorAnimationController: errorController,
                autoFocus: true,
                keyboardType: TextInputType.number,

                enableActiveFill: true,
                animationType: AnimationType.fade,
                separatorBuilder: (_, __) => const SizedBox(width: 6),

                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),

                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 50,
                  fieldWidth: 44,

                  inactiveColor: Colors.grey.shade300,
                  inactiveFillColor: Colors.white,

                  selectedColor: AppColors.secondary,
                  selectedFillColor: Colors.white,

                  activeColor: AppColors.secondary,
                  activeFillColor: Colors.white,
                ),

                onCompleted: (code) {
                  context.read<AuthCubit>().verifyCode(code);
                },
              ),
            ),

            const SizedBox(height: 16),

            GestureDetector(
              onTap: seconds == 0
                  ? () async {
                      if (!mounted) return;
                      setState(() => seconds = 59);
                      startTimer();
                      pinController.clear();
                      final phone = await sl<AuthLocalDataSource>().getPhone();
                      if (mounted && phone != null) {
                        context.read<AuthCubit>().sendCode(phone);
                      }
                    }
                  : null,

              child: Text(
                seconds > 0
                    ? 'Отправить код повторно: 00:${seconds.toString().padLeft(2, '0')}'
                    : 'Отправить код повторно',
                style: TextStyle(
                  fontSize: 14,
                  color: seconds > 0 ? Colors.grey : AppColors.secondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
