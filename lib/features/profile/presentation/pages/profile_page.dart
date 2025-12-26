import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/home/presentation/pages/home_page.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/notification_page.dart';
import 'package:talas_jarnama/features/profile/widgets/announcement_widget.dart';
import 'package:talas_jarnama/features/profile/widgets/button_widget.dart';
import 'package:talas_jarnama/features/profile/widgets/no_announcement_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  ProfilePageState createState() => ProfilePageState();
}

class ProfilePageState extends State<ProfilePage> {
  bool noAds = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            MainNavBar.of(context)?.onItemTapped(0);
          },
          icon: Icon(Icons.arrow_back_ios, size: 32),
        ),
        title: Text(
          "Мой Профиль",
          style: TextStyle(
            fontSize: 16,
            color: AppColors.black,
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            top: 20,
            right: 24,
            bottom: 70,
          ),
          child: Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.white,
                  child: Image.asset(
                    'assets/icons/person.png',
                    width: 60,
                    height: 60,
                  ),
                ),
                title: Text(
                  "Аман Аманов",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "+996 700 123 456",
                  style: TextStyle(color: AppColors.black, fontSize: 11),
                ),
              ),
              SizedBox(height: 24),
              ButtonWidget(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditProfilePage()),
                  );
                },
                iconPath: 'assets/icons/pencil.png',
                text: "Редактировать профиль",
                textColor: AppColors.black,
                iconColor: AppColors.black,
              ),
              SizedBox(height: 8),
              ButtonWidget(
                onPressed: () {
                  onPressed:
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NotificationPage(),
                      ),
                    );
                  };
                },

                iconPath: 'assets/icons/notification.png',
                text: "Уведомления",
                textColor: AppColors.black,
                iconColor: AppColors.black,
              ),
              SizedBox(height: 8),
              ButtonWidget(
                onPressed: () {
                  _showDialog(context);
                },
                iconPath: 'assets/icons/rightbar_close.png',
                text: "Выйти",
                textColor: AppColors.red,
                iconColor: AppColors.red,
              ),
              SizedBox(height: 25),
              noAds ? AnnoucementWidget() : NoAnnouncementWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic> _showDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Center(
          child: Text("Вы действительно хотите\n выйти из приложения?"),
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          color: AppColors.black,
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFEF4444),
              foregroundColor: Colors.black,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            onPressed: () {
              context.pop();

              context.read<AuthCubit>().logout();

              MainNavBar.of(context)?.onItemTapped(0);

              // 4. Багыттоо
              context.go('/main_nav_bar');
            },
            child: const Text(
              "Выйти",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                color: AppColors.white,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gray,
              elevation: 0,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Отмена",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
