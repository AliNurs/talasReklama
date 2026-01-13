import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';
import 'package:talas_jarnama/features/profile/domain/entity/profile_entity.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/update_profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/update_profile_state.dart';
import 'package:talas_jarnama/injection_container.dart';

class EditProfilePage extends StatefulWidget {
  final ProfileEntity profile;
  const EditProfilePage({super.key, required this.profile});

  @override
  EditProfilePageState createState() => EditProfilePageState();
}

class EditProfilePageState extends State<EditProfilePage> {
  late final TextEditingController lastNameController;
  late final TextEditingController firstNameController;
  late final TextEditingController tgUsernameController;
  late final TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    lastNameController = TextEditingController(text: widget.profile.lastName);
    firstNameController = TextEditingController(text: widget.profile.firstName);
    tgUsernameController = TextEditingController(text: widget.profile.username);
    phoneController = TextEditingController(text: widget.profile.phone);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UpdateProfileCubit>(),
      child: BlocListener<UpdateProfileCubit, UpdateProfileState>(
        listener: (context, state) {
          if (state.status == UpdateProfileStatus.loading) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Обновление...')));
          } else if (state.status == UpdateProfileStatus.success) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Профиль обновлен!')));
            // Обновляем основной кубит профиля
            context.read<ProfileCubit>().loadProfile();
            context.pop();
          } else if (state.status == UpdateProfileStatus.error) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Ошибка: ${state.error}')));
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: const Icon(
                Icons.arrow_back_ios,
                size: 30,
                color: AppColors.black,
              ),
            ),
            title: const Text(
              "Редактирование профиля",
              style: TextStyle(
                fontSize: 16,
                color: AppColors.black,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Column(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 39,
                ),
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/icons/person.png',
                        height: 120,
                        width: 120,
                      ),
                    ),
                    const SizedBox(height: 40),
                    TextField(
                      controller: lastNameController,
                      decoration: InputDecoration(
                        labelText: 'Фамилия',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFFB0B0B0),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: firstNameController,
                      decoration: InputDecoration(
                        labelText: 'Имя',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFFB0B0B0),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: phoneController,
                      decoration: InputDecoration(
                        labelText: 'Номер телефона',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFFB0B0B0),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                    // Дополнительные поля
                  ],
                ),
              ),
              Expanded(
                child: Container(),
              ), // Это "заполняет" пространство и держит кнопку внизу
              Builder(
                builder: (context) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: ElevatedButton(
                      onPressed: () {
                        if (firstNameController.text.isNotEmpty &&
                            lastNameController.text.isNotEmpty &&
                            phoneController.text.isNotEmpty) {
                          final request = UpdateProfileRequest(
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            tgUsername: tgUsernameController.text,
                            phone: phoneController.text,
                          );

                          context.read<UpdateProfileCubit>().updateProfile(
                            request,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: const Color(0xFFFE5901),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: const Text(
                        "Сохранить изменения",
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Montserrat',
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
