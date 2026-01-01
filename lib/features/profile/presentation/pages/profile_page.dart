import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_state.dart';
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
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
          icon: Icon(Icons.arrow_back_ios, size: 32, color: AppColors.black),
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
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 25),
          child: Column(
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state.status == ProfileStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.status == ProfileStatus.error) {
                    return Center(child: Text(state.error ?? 'Error'));
                  }

                  if (state.status == ProfileStatus.success) {
                    final profile = state.profile!;

                    return ListTile(
                      leading: CircleAvatar(
                        radius: 60,
                        backgroundColor: AppColors.white,

                        child: Image.asset('assets/icons/person.png'),
                      ),

                      title: Text(
                        profile.username,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        profile.phone,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }
                  return const SizedBox();
                },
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

                iconPath: 'assets/icons/notification.svg',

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
              context.canPop();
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
