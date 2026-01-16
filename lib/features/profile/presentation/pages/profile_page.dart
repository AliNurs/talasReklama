import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/basket/presentation/pages/basket_page.dart';
import 'package:talas_jarnama/features/details/presentation/pages/details_page.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/my_ads_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/my_ads_state.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_state.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/notification_page.dart';
import 'package:talas_jarnama/features/profile/widgets/announcement_widget.dart';
import 'package:talas_jarnama/features/profile/widgets/button_widget.dart';
import 'package:talas_jarnama/features/profile/widgets/no_announcement_widget.dart';
import 'package:talas_jarnama/injection_container.dart';

import '../../../../core/widgets/build_images.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  ProfilePageState createState() => ProfilePageState();
}

class ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MyAdsCubit>()..loadMyAds(),
      child: Scaffold(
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

              MainNavBar.of(context)?.onItemTapped(0);
            },
            icon: Icon(Icons.arrow_back_ios, size: 32, color: AppColors.black),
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
        body: RefreshIndicator(
          color: AppColors.primary,
          backgroundColor: AppColors.white,
          onRefresh: () async {
            await Future.wait([
              context.read<ProfileCubit>().loadProfile(),
              context.read<MyAdsCubit>().loadMyAds(),
            ]);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 25),
              child: Column(
                children: [
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      if (state.status == ProfileStatus.loading) {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 60,
                              backgroundColor: AppColors.white,

                              child: Image.asset('assets/icons/person.png'),
                            ),

                            title: Text(
                              'Неизвестно',
                              style: const TextStyle(
                                color: AppColors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              'Неизвестно',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                      }

                      if (state.status == ProfileStatus.error) {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 60,
                              backgroundColor: AppColors.white,

                              child: Image.asset('assets/icons/person.png'),
                            ),

                            title: Text(
                              'Неизвестно',
                              style: const TextStyle(
                                color: AppColors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              'Неизвестно',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                        ;
                      }

                      if (state.status == ProfileStatus.success) {
                        final profile = state.profile!;
                        log("ProfileUI: ${profile.firstName}");
                        return Row(
                          spacing: 16,
                          children: [
                            CircleAvatar(
                              radius: 30,
                              child: profile.avatar.isNotEmpty
                                  ? buildImage(profile.avatar)
                                  : Image.asset('assets/icons/person.png'),
                            ),
                            Column(
                              children: [
                                Text(
                                  profile.firstName.isNotEmpty
                                      ? profile.firstName
                                      : 'Без имени',
                                  style: const TextStyle(
                                    color: AppColors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  "+${profile.phone.isNotEmpty ? profile.phone : 'Без номера'}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }
                      return const SizedBox();
                    },
                  ),

                  SizedBox(height: 24),
                  ButtonWidget(
                    onPressed: () {
                      final profileState = context.read<ProfileCubit>().state;
                      if (profileState.status == ProfileStatus.success &&
                          profileState.profile != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<ProfileCubit>(),
                              child: EditProfilePage(
                                profile: profileState.profile!,
                              ),
                            ),
                          ),
                        );
                      }
                    },
                    iconPath: 'assets/icons/edit_profile.svg',
                    text: "Редактировать профиль",
                    textColor: AppColors.black,
                    iconColor: AppColors.black,
                  ),
                  SizedBox(height: 8),
                  ButtonWidget(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NotificationPage(),
                        ),
                      );
                    },
                    iconPath: 'assets/icons/notify.svg',
                    text: "Уведомления",
                    textColor: AppColors.black,
                    iconColor: AppColors.black,
                  ),
                  SizedBox(height: 8),
                  ButtonWidget(
                    onPressed: () {
                      _showDialog(context);
                    },
                    iconPath: 'assets/icons/leave_app.svg',
                    text: "Выйти",
                    textColor: AppColors.red,
                    iconColor: AppColors.red,
                  ),
                  const SizedBox(height: 25),
                  BlocBuilder<MyAdsCubit, MyAdsState>(
                    builder: (context, state) {
                      if (state.status == MyAdsStatus.loading) {
                        return const AppLoader();
                      }

                      if (state.status == MyAdsStatus.error) {
                        return NoAnnouncementWidget();
                      }

                      if (state.status == MyAdsStatus.empty) {
                        return const NoAnnouncementWidget();
                      }

                      if (state.status == MyAdsStatus.success) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: const Text(
                                "Ваши объявления",
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state.ads.length,
                              itemBuilder: (context, index) {
                                final ad = state.ads[index];
                                return AnnoucementWidget(
                                  ad: ad,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            DetailsPage(adId: ad.id),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        );
                      }
                      return const SizedBox();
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

  Future<dynamic> _showDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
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
              backgroundColor: AppColors.primary,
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
              Navigator.of(context).pop();
              // context.canPop();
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
