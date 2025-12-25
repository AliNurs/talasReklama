import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class GuestProfilePage extends StatefulWidget {
  const GuestProfilePage({super.key});

  @override
  GuestProfilePageState createState() => GuestProfilePageState();
}

class GuestProfilePageState extends State<GuestProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 92, horizontal: 24),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(child: Image.asset('assets/images/logging-in.png')),
              SizedBox(height: 23.61),
              Text(
                "Вы не вошли в аккаунт",
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  color: AppColors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: Text(
                  "  Войдите или зарегистрируйтесь, чтобы\n получить доступ к полному функционалу.",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: Color(0xFFA3A3A3),
                    fontSize: 14,
                  ),
                ),
              ),
              SizedBox(height: 155),
              ElevatedButton(
                onPressed: () {
                  context.go('/registration');
                },
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Color(0xFFFE5901),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                    side: BorderSide.none,
                  ),
                ),

                child: Text(
                  "Зарегистрироваться",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Montserrat',
                    color: AppColors.white,
                  ),
                ),
              ),
              SizedBox(height: 19),
              ElevatedButton(
                onPressed: () {
                  context.go('/home');
                },
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: AppColors.gray,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                    side: BorderSide.none,
                  ),
                ),

                child: Text(
                  "Войти в аккаунт",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Montserrat',
                    color: AppColors.black,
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
