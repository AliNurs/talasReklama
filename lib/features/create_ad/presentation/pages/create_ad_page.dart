import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/core/widgets/custom_elevated_button.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_state.dart';
import 'package:talas_jarnama/features/create_ad/presentation/widgets/category_selector_dialog.dart';
import 'package:talas_jarnama/features/create_ad/presentation/widgets/photo_picker_section.dart';
import 'package:talas_jarnama/features/create_ad/presentation/widgets/price_section.dart';
import 'package:talas_jarnama/injection_container.dart' as di;

class CreateAdPage extends StatelessWidget {
  const CreateAdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<CreateAdCubit>(),
      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text('Создание объявления', style: AppTextStyles.h3),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Отмена',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'Montserrat',
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        body: BlocConsumer<CreateAdCubit, CreateAdState>(
          listener: (context, state) {
            if (state is CreateAdSuccess) {
              _showSuccessDialog(context);
            }
            if (state is CreateAdError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
            if (state is CreateAdCategorySelectorOpen) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showDialog(
                  context: context,
                  builder: (_) => BlocProvider.value(
                    value: BlocProvider.of<CreateAdCubit>(context),
                    child: const CategorySelectorDialog(),
                  ),
                ).then((_) {
                  if (context.mounted) {
                    context.read<CreateAdCubit>().applyCategory();
                  }
                });
              });
            }
          },
          builder: (context, state) {
            final ad = state.ad;

            return Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PhotoPickerSection(ad: ad),
                      const SizedBox(height: 20),
                      Text('Заголовок объявления', style: AppTextStyles.body),
                      const SizedBox(height: 8),
                      TextField(
                        onChanged: (v) =>
                            context.read<CreateAdCubit>().updateTitle(v),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          hintText: 'Название',
                          hintStyle: AppTextStyles.registrationInput,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: AppColors.gray,
                              width: 1.5,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: AppColors.primary,
                              width: 1.8,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: AppColors.gray,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text('Описание', style: AppTextStyles.body),
                      const SizedBox(height: 8),
                      TextField(
                        onChanged: (v) =>
                            context.read<CreateAdCubit>().updateDescription(v),
                        maxLines: 6,
                        decoration: InputDecoration(
                          hintText: 'Описание',
                          hintStyle: AppTextStyles.registrationInput,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 202, 202, 202),
                              width: 1.5,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: AppColors.primary,
                              width: 1.8,
                            ),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: const Color.fromARGB(255, 202, 202, 202),
                              width: 1.5,
                            ),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text('Категория', style: AppTextStyles.body),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => context
                            .read<CreateAdCubit>()
                            .openCategorySelector(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: AppColors.gray,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                ad.category?.name ?? 'Выбрать',
                                style: ad.category != null
                                    ? AppTextStyles.body
                                    : AppTextStyles.registrationInput,
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 20,
                                color: ad.category != null
                                    ? AppColors.black
                                    : AppColors.gray,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      PriceSection(ad: ad),
                      const SizedBox(height: 20),
                      Text('Контактная информация', style: AppTextStyles.body),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: AppColors.gray, width: 1.5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text('Аман Аманов', style: AppTextStyles.body),
                                TextButton(
                                  onPressed: () {},
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 0,
                                      vertical: 8,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: const Text(
                                    'Изменить',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontFamily: 'Montserrat',
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _buildContactRow(
                              'assets/icons/call.svg',
                              '+996 555 555 555',
                            ),
                            const SizedBox(height: 8),
                            _buildContactRow(
                              'assets/icons/whatsapp.svg',
                              '+996 555 555 555',
                            ),
                            const SizedBox(height: 8),
                            _buildContactRow(
                              'assets/icons/telegram.svg',
                              '@john_doe',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: CustomElevatedButton(
                          text: 'Опубликовать',
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          textStyle: AppTextStyles.button,
                          onPressed: state is CreateAdLoading
                              ? null
                              : () {
                                  if (context.read<AuthCubit>().canCreateAd()) {
                                    context.read<CreateAdCubit>().publish();
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Сначала авторизуйтесь'),
                                      ),
                                    );
                                  }
                                },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                if (state is CreateAdLoading)
                  Container(
                    color: Colors.white.withOpacity(0.8),
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(color: AppColors.primary),
                          SizedBox(height: 16),
                          Text(
                            'Загрузка...',
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Montserrat',
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildContactRow(String iconPath, String text) {
    return Row(
      children: [
        SvgPicture.asset(iconPath, width: 20, height: 20, fit: BoxFit.contain),
        const SizedBox(width: 12),
        Text(text, style: AppTextStyles.registrationInput),
      ],
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),

        contentPadding: const EdgeInsets.fromLTRB(24, 32, 24, 24),

        content: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: 300,
            maxWidth: 350,
            minHeight: 150,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 40,
              ),
              const SizedBox(height: 20),
              Text(
                'Объявление опубликовано',
                textAlign: TextAlign.center,
                style: AppTextStyles.h3,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: CustomElevatedButton(
                  text: 'Назад',
                  textStyle: AppTextStyles.button,
                  borderRadius: 50,
                  backgroundColor: AppColors.primary,
                  onPressed: () {
                    context.pop();
                    Navigator.pop(context, true);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
