import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/data/models/auth_register_model.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/example_page.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_text_field.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  final lastNameController = TextEditingController();
  final firstNameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();

  late final AuthRepository _authRepository;
  @override
  void initState() {
    super.initState();
    // _authRepository = AuthRepositoryImpl(AuthRemoteDataSource());
  }

  @override
  void dispose() {
    lastNameController.dispose();
    firstNameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
    super.dispose();
  }

  Future<void> _onRegister() async {
    if (_formKey.currentState!.validate()) {
      final model = AuthRegisterModel(
        phone: phoneController.text,
        password: passwordController.text,
        firstName: firstNameController.text,
        lastName: lastNameController.text,
      );

      try {
        // await _authRepository.register(model);

        context.go('/main_nav_bar');
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Ошибка регистрации')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthCodeSent) {
          context.go('/sms');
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
          title: const Text('Регистрация'),
          centerTitle: true,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_outlined),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  /// ФАМИЛИЯ
                  CustomTextfield(
                    label: 'Фамилия',
                    hint: 'Введите фамилию',
                    controller: lastNameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Фамилия обязательна';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  /// ИМЯ
                  CustomTextfield(
                    label: 'Имя',
                    hint: 'Введите имя',
                    controller: firstNameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Имя обязательно';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  /// ТЕЛЕФОН
                  CustomTextfield(
                    label: 'Номер телефона',
                    hint: '996',
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Введите номер телефона';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  /// ПАРОЛЬ
                  CustomTextfield(
                    label: 'Пароль',
                    hint: '********',
                    isPassword: true,
                    prefixIcon: Icons.lock,
                    helperText:
                        'Минимум 8 символов, одна цифра и одна заглавная',
                    controller: passwordController,
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return 'Минимум 8 символов';
                      }
                      if (!RegExp(r'[A-Z]').hasMatch(value)) {
                        return 'Добавьте заглавную букву';
                      }
                      if (!RegExp(r'[0-9]').hasMatch(value)) {
                        return 'Добавьте цифру';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  CustomTextfield(
                    label: 'Повторите пароль',
                    hint: '********',
                    isPassword: true,
                    prefixIcon: Icons.lock,
                    controller: repeatPasswordController,
                    validator: (value) {
                      if (value != passwordController.text) {
                        return 'Пароли не совпадают';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 32),

                  /// КНОПКА
                  CustomButton(
                    text: 'Зарегистрироваться',

                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    onPressed: () {
                      final registerEntity = RegisterEntity(
                        phone: phoneController.text,
                        password: passwordController.text,
                        firstName: firstNameController.text,
                        lastName: lastNameController.text,
                      );

                      context.read<AuthCubit>().startRegistration(
                        registerEntity,
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  /// ВОЙТИ
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: 'Уже есть аккаунт? ',
                        style: const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: 'Войти',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const ExamplePage(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
