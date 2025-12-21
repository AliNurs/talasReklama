import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class SmsPage extends StatefulWidget {
  const SmsPage({super.key});

  @override
  State<SmsPage> createState() => _SmsPageState();
}

class _SmsPageState extends State<SmsPage> {
  int seconds = 59;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: const Text('Введите код из сообщений'),
        centerTitle: true,
        leading: const Icon(Icons.arrow_back_ios_new_outlined),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Мы отправили 6-значный код на ваш\nномер +996 700 123 456',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: PinCodeTextField(
              appContext: context,
              length: 6,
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

              onCompleted: (code) async {
                debugPrint('Код толук киргизилди: $code');

                final isValid = true;

                if (!mounted) return;

                if (isValid) {
                  Navigator.pushNamed(context, '/reset-password');
                }
              },
            ),
          ),
          

          const SizedBox(height: 16),

          GestureDetector(
            onTap: seconds == 0
                ? () {
                    setState(() {
                      seconds = 59;
                    });
                    startTimer();
                    debugPrint('Код кайра жөнөтүлдү');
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
    );
  }
}
