import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/update_profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/update_profile_state.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  EditProfilePageState createState() => EditProfilePageState();
}

class EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void _saveChanges() {
    if (firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty &&
        phoneController.text.isNotEmpty) {
      final fullName = '${firstNameController.text} ${lastNameController.text}';

      final request = UpdateProfileRequest(
        username: fullName,
        phone: phoneController.text,
      );

      // Cubit аркылуу чакыруу
      context.read<UpdateProfileCubit>().updateProfile(request);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UpdateProfileCubit, UpdateProfileState>(
      listener: (context, state) {
        if (state.status == UpdateProfileStatus.loading) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Обновление...')));
        } else if (state.status == UpdateProfileStatus.success) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Профиль обновлен!')));
        } else if (state.status == UpdateProfileStatus.error) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Ошибка: ${state.error}')));
        }
      },

      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              context.canPop();
            },
            icon: Icon(Icons.arrow_back_ios, size: 30, color: AppColors.black),
          ),
          title: Text(
            "Редактирование профиля",
            style: TextStyle(
              fontSize: 16,
              color: AppColors.black,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.bold,
            ),
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 30, color: AppColors.black),
        ),
        title: Text(
          "Редактирование профиля",
          style: TextStyle(
            fontSize: 16,
            color: AppColors.black,
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            top: 39,
            right: 24,
            bottom: 5,
          ),
          child: Column(
            children: [
              Center(child: Image.asset('assets/icons/avatar.jpg')),
              SizedBox(height: 138),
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
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFFB0B0B0),
                      width: 1,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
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
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFFB0B0B0),
                      width: 1,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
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
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFFB0B0B0),
                      width: 1,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 79),
              ElevatedButton(
                onPressed: _saveChanges,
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
                  "Сохранить изменения",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Montserrat',
                    color: AppColors.white,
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
