// features/create_ad/presentation/widgets/photo_picker_section.dart

import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
          dashPattern: const [8, 6],
          strokeWidth: 2,
          color: Colors.grey.shade400,
          padding: EdgeInsets.zero,
        ),
        child: Container(
          width: double.infinity,
          height: 240,
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
          ),
          child: hasPhotos ? _buildSelectedPhotos(context) : _buildEmptyState(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/icons/download.png', width: 80, height: 80),
        const SizedBox(height: 24),
        const Text(
          'Загрузите фото услуги',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        const Text(
          'Можно добавить до 5 фото\nот 2мб',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.4),
        ),
      ],
    );
  }

  Widget _buildSelectedPhotos(BuildContext context) {
    final displayPhotos = ad.imagePaths.take(5).toList();

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Фотографии',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => BlocProvider.value(
                      value: context.read<CreateAdCubit>(),
                      child: const PhotoPickerDialog(),
                    ),
                  );
                },
                child: const Text(
                  'Изменить',
                  style: TextStyle(color: Colors.orange),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: displayPhotos.asMap().entries.map((entry) {
                return Stack(
                  clipBehavior: Clip.none,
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
                      right: -6,
                      top: -6,
                      child: GestureDetector(
                        onTap: () => context.read<CreateAdCubit>().removeImage(
                          entry.key,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 18,
                            color: Colors.orange,
                          ),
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
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
