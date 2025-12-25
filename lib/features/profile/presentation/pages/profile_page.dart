import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
<<<<<<< HEAD
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_state.dart';
=======
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';
>>>>>>> 4e4063d3efd1413ef7e46008d44be9316c7fe338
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
      backgroundColor: Colors.red,
      appBar: AppBar(
        leading: IconButton(
<<<<<<< HEAD
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
          icon: Icon(Icons.arrow_back_ios, size: 32, color: AppColors.black),
=======
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MainNavBar()),
          ),
          icon: Icon(Icons.arrow_back_ios, size: 32),
>>>>>>> 4e4063d3efd1413ef7e46008d44be9316c7fe338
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
                        radius: 30,
                        backgroundColor: AppColors.white,
                        backgroundImage:
                            profile.avatar != null && profile.avatar!.isNotEmpty
                            ? NetworkImage(profile.avatar!)
                            : null,
                        child: profile.avatar == null || profile.avatar!.isEmpty
                            ? Icon(
                                Icons.person,
                                size: 32,
                                color: AppColors.gray,
                              )
                            : null,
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
                iconPath: 'assets/icons/pencil.svg',
                text: "Редактировать профиль",
                textColor: AppColors.black,
                iconColor: AppColors.black,
              ),
              SizedBox(height: 8),
              ButtonWidget(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NotificationPage()),
                  );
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
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/main_nav_bar');
              }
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
