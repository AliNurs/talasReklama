import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/core/widgets/custom_elevated_button.dart';
import 'package:talas_jarnama/features/create_ad/domain/entities/create_ad_entity.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_state.dart';
import 'package:talas_jarnama/features/create_ad/presentation/widgets/category_selector_dialog.dart';
import 'package:talas_jarnama/features/create_ad/presentation/widgets/photo_picker_section.dart';
import 'package:talas_jarnama/features/create_ad/presentation/widgets/price_section.dart';

class CreateAdPage extends StatelessWidget {
  const CreateAdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CreateAdCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text('Создание объявления'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Отмена', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
        body: BlocConsumer<CreateAdCubit, CreateAdState>(
          listener: (context, state) {
            if (state is CreateAdSuccess) {
              _showSuccessDialog(context);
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
            if (state is CreateAdLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final ad = (state is CreateAdInitial) ? state.ad : CreateAdEntity();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PhotoPickerSection(ad: ad),
                  const SizedBox(height: 32),
                  Text('Заголовок объявления', style: AppTextStyles.body),
                  const SizedBox(height: 8),
                  TextField(
                    onChanged: (v) =>
                        context.read<CreateAdCubit>().updateTitle(v),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: 'Название',
                      hintStyle: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 14,
                        color: Colors.grey,
                      ),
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
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: const Color.fromARGB(255, 202, 202, 202),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Описание', style: AppTextStyles.body),
                  const SizedBox(height: 8),
                  TextField(
                    onChanged: (v) =>
                        context.read<CreateAdCubit>().updateDescription(v),
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: 'Описание',
                      hintStyle: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 14,
                        color: Colors.grey,
                      ),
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
                  const SizedBox(height: 32),
                  Text('Категория', style: AppTextStyles.body),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () =>
                        context.read<CreateAdCubit>().openCategorySelector(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey, width: 1.5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            ad.category?.name ?? 'Выбрать',
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 14,
                              color: ad.category == null
                                  ? Colors.grey
                                  : Colors.black,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  PriceSection(ad: ad),
                  const SizedBox(height: 32),
                  Text('Контактная информация', style: AppTextStyles.body),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey, width: 1.5),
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
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Изменить',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontFamily: 'Nunito',
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildContactRow(
                          'assets/icons/call.png',
                          '+996 555 555 555',
                        ),
                        const SizedBox(height: 8),
                        _buildContactRow(
                          'assets/icons/whatsapp.png',
                          '+996 555 555 555',
                        ),
                        const SizedBox(height: 8),
                        _buildContactRow(
                          'assets/icons/telegram.png',
                          '@john_doe',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: CustomElevatedButton(
                      text: 'Опубликовать',
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      onPressed: () => context.read<CreateAdCubit>().publish(),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContactRow(String imagePath, String text) {
    return Row(
      children: [
        Image.asset(imagePath, width: 20, height: 20, fit: BoxFit.contain),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Nunito',
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
              const Icon(Icons.check_circle, color: Colors.teal, size: 45),
              const SizedBox(height: 24),
              const Text(
                'Объявление опубликовано',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: CustomElevatedButton(
                  text: 'Назад',
                  borderRadius: 50,
                  backgroundColor: AppColors.primary,
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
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
