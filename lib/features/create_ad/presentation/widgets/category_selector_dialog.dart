import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/core/widgets/custom_elevated_button.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_state.dart';

class CategorySelectorDialog extends StatelessWidget {
  const CategorySelectorDialog({super.key});

  String _getCategoryIcon(String categoryName) {
    final Map<String, String> iconMap = {
      'Транспорт': 'assets/icons/transport.svg',
      'Недвижимость': 'assets/icons/real_estate.svg',
      'Мебель': 'assets/icons/furniture.svg',
      'Электроника': 'assets/icons/electronics.svg',
      'Одежда и обувь': 'assets/icons/clothing.svg',
      'Услуги': 'assets/icons/services.svg',
    };
    return iconMap[categoryName] ?? 'assets/icons/default.svg';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateAdCubit, CreateAdState>(
      builder: (context, state) {
        if (state is! CreateAdCategorySelectorOpen) {
          return const SizedBox();
        }

        final cats = state.categories;
        final count = state.selectedCount;

        return Dialog(
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Выбрать категорию', style: AppTextStyles.h3),
                  const SizedBox(height: 24),

                  // Сетка категорий
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.85,
                        ),
                    itemCount: cats.length,
                    itemBuilder: (context, index) {
                      final category = cats[index];
                      return _CategoryCard(
                        name: category.name,
                        iconPath: _getCategoryIcon(category.name),
                        isSelected: category.isSelected,
                        onTap: () => context
                            .read<CreateAdCubit>()
                            .selectCategory(category.name),
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    child: CustomElevatedButton(
                      text: 'Выбрать ($count)',
                      backgroundColor: AppColors.primary,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String name;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.name,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: AppColors.primary, width: 2)
              : null,
        ),
        child: Stack(
          children: [
            if (isSelected)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 16),
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Center(
                      child: SvgPicture.asset(
                        iconPath,
                        width: 60,
                        height: 60,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    name,
                    style: AppTextStyles.body.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
