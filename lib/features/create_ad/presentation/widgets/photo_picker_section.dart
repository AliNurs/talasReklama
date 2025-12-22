import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/create_ad/domain/entities/create_ad_entity.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';
import 'package:talas_jarnama/features/create_ad/presentation/widgets/photo_picker_diolog.dart';

class PhotoPickerSection extends StatelessWidget {
  final CreateAdEntity ad;

  const PhotoPickerSection({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    final hasPhotos = ad.imagePaths.isNotEmpty;

    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => BlocProvider.value(
            value: context.read<CreateAdCubit>(),
            child: const PhotoPickerDialog(),
          ),
        );
      },
      child: DottedBorder(
        options: RectDottedBorderOptions(
          dashPattern: const [16, 16],
          strokeWidth: 3,
          color: Colors.grey.shade400,
          padding: EdgeInsets.zero,
        ),
        child: Container(
          width: double.infinity,
          height: 222,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: hasPhotos ? _buildSelectedPhotos(context) : _buildEmptyState(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/icons/upload.svg', width: 100, height: 100),
          const SizedBox(height: 10),
          Text(
            'Загрузите фото услуги',
            style: AppTextStyles.h3,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            'Можно добавить до 5 фото\nот 2мб',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'Montserrat',
              color: AppColors.mediumGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedPhotos(BuildContext context) {
    final displayPhotos = ad.imagePaths.take(5).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: displayPhotos.asMap().entries.map((entry) {
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(entry.value),
                        width: 75,
                        height: 75,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: GestureDetector(
                        onTap: () => context.read<CreateAdCubit>().removeImage(
                          entry.key,
                        ),
                        child: Icon(
                          Icons.remove_circle,
                          size: 18,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
          if (displayPhotos.length < 5)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Center(
                child: Text(
                  'Можно добавить ещё ${5 - displayPhotos.length} фото',
                  style: AppTextStyles.registrationInput,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
