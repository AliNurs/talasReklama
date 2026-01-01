import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/core/widgets/custom_elevated_button.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_state.dart';

enum PhotoSource { camera, gallery }

class PhotoPickerDialog extends StatefulWidget {
  const PhotoPickerDialog({super.key});

  @override
  State<PhotoPickerDialog> createState() => _PhotoPickerDialogState();
}

class _PhotoPickerDialogState extends State<PhotoPickerDialog> {
  PhotoSource currentSource = PhotoSource.camera;
  List<String> tempSelectedPaths = [];
  Set<String> unselectedPaths = {};

  @override
  void initState() {
    super.initState();
    final state = context.read<CreateAdCubit>().state;
    if (state is CreateAdInitial) {
      tempSelectedPaths = List.from(state.ad.imagePaths);
    }
  }

  @override
  Widget build(BuildContext context) {
    final actualSelectedCount = tempSelectedPaths
        .where((path) => !unselectedPaths.contains(path))
        .length;

    final isCameraActive = currentSource == PhotoSource.camera;
    final bool isLimitReached = actualSelectedCount >= 5;

    return Dialog(
      backgroundColor: Colors.black,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Выберите фотографии', style: AppTextStyles.h3),
            const SizedBox(height: 20),

            Row(
              children: [
                _buildTab(
                  'Сделать фото',
                  isActive: isCameraActive,
                  onTap: () =>
                      setState(() => currentSource = PhotoSource.camera),
                ),
                const SizedBox(width: 32),
                _buildTab(
                  'Из галереи',
                  isActive: !isCameraActive,
                  onTap: () {
                    setState(() => currentSource = PhotoSource.gallery);
                    _pickFromGallery();
                  },
                ),
              ],
            ),

            const SizedBox(height: 32),

            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: _buildPhotoGrid(isCameraActive, isLimitReached),
            ),

            const SizedBox(height: 16),

            if (isLimitReached)
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text(
                  'Можно выбрать до 5 фотографий',
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Montserrat',
                    color: AppColors.primary,
                  ),
                ),
              ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: CustomElevatedButton(
                text: 'Выбрать ($actualSelectedCount)',
                backgroundColor: AppColors.primary,
                borderRadius: 50,
                onPressed: () {
                  final finalSelection = tempSelectedPaths
                      .where((p) => !unselectedPaths.contains(p))
                      .toList();
                  context.read<CreateAdCubit>().updatePhotos(finalSelection);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoGrid(bool isCameraActive, bool isLimitReached) {
    return SingleChildScrollView(
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          if (isCameraActive) _buildCameraActionCard(isLimitReached),
          ...tempSelectedPaths.map(_buildPhotoThumbnail),
        ],
      ),
    );
  }

  Widget _buildCameraActionCard(bool isLimitReached) {
    final color = isLimitReached ? AppColors.primary : AppColors.gray;

    return GestureDetector(
      onTap: isLimitReached ? null : _takePhoto,
      child: DottedBorder(
        options: RectDottedBorderOptions(
          dashPattern: const [8, 10],
          strokeWidth: 2,
          color: color,
        ),
        child: SizedBox(
          width: 90,
          height: 90,
          child: Icon(Icons.camera_alt_outlined, color: color, size: 32),
        ),
      ),
    );
  }

  Widget _buildPhotoThumbnail(String path) {
    final bool isSelected = !unselectedPaths.contains(path);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            unselectedPaths.add(path);
          } else {
            final count = tempSelectedPaths
                .where((p) => !unselectedPaths.contains(p))
                .length;
            if (count < 5) unselectedPaths.remove(path);
          }
        });
      },
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(path),
              width: 96,
              height: 96,
              fit: BoxFit.cover,
            ),
          ),

          if (!isSelected)
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
            ),

          Positioned(
            right: 8,
            top: 8,
            child: SvgPicture.asset(
              isSelected
                  ? 'assets/icons/check.svg'
                  : 'assets/icons/uncheck.svg',
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(
    String title, {
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              color: isActive ? AppColors.primary : Colors.black,
            ),
          ),
          if (isActive)
            Container(
              height: 2,
              width: 115,
              margin: const EdgeInsets.only(top: 4),
              color: AppColors.primary,
            ),
        ],
      ),
    );
  }

  Future<void> _takePhoto() async {
    final cubit = context.read<CreateAdCubit>();
    final path = await cubit.pickFromCameraTemp();
    if (path != null) {
      setState(() => tempSelectedPaths.add(path));
    }
  }

  Future<void> _pickFromGallery() async {
    final cubit = context.read<CreateAdCubit>();
    final paths = await cubit.pickFromGalleryTemp();
    if (paths.isNotEmpty) {
      setState(() => tempSelectedPaths.addAll(paths));
    }
  }
}
