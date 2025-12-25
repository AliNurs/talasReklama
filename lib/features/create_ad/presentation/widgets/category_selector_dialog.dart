import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/core/widgets/custom_elevated_button.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_state.dart';

class CategorySelectorDialog extends StatelessWidget {
  const CategorySelectorDialog({super.key});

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text('Категории', style: AppTextStyles.h3),
                  ),

                  const SizedBox(height: 24),

                  ...cats.map(
                    (c) => CheckboxListTile(
                      title: Transform.translate(
                        offset: const Offset(-12, 0),
                        child: Text(c.name, style: AppTextStyles.body),
                      ),
                      value: c.isSelected,
                      onChanged: (_) =>
                          context.read<CreateAdCubit>().selectCategory(c.name),

                      activeColor: AppColors.primary,

                      checkColor: Colors.white,
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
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
