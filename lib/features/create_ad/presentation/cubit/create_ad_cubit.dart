import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talas_jarnama/features/create_ad/domain/entities/create_ad_entity.dart';

import '../../../search/domain/entities/filter_entity.dart';
import '../../domain/usecases/create_ad_usecase.dart';
import 'create_ad_state.dart';

class CreateAdCubit extends Cubit<CreateAdState> {
  final CreateAdUseCase createAdUseCase;
  final ImagePicker _picker = ImagePicker();

  final List<CategoryEntity> _allCategories = [
    CategoryEntity(id: 1, name: 'Транспорт'),
    CategoryEntity(id: 2, name: 'Недвижимость'),
    CategoryEntity(id: 3, name: 'Мебель'),
    CategoryEntity(id: 4, name: 'Электроника'),
    CategoryEntity(id: 5, name: 'Одежда и обувь'),
    CategoryEntity(id: 6, name: 'Услуги'),
  ];

  CreateAdEntity? _lastAdBeforeFilter;

  CreateAdCubit({required this.createAdUseCase})
    : super(const CreateAdInitial(CreateAdEntity()));

  void updateTitle(String title) {
    if (state is CreateAdInitial) {
      final current = (state as CreateAdInitial).ad;
      emit(CreateAdInitial(current.copyWith(title: title)));
    }
  }

  void updateDescription(String description) {
    if (state is CreateAdInitial) {
      final current = (state as CreateAdInitial).ad;
      emit(CreateAdInitial(current.copyWith(description: description)));
    }
  }

  void updatePrice(String price) {
    if (state is CreateAdInitial) {
      final current = (state as CreateAdInitial).ad;
      emit(
        CreateAdInitial(current.copyWith(price: price, isNegotiable: false)),
      );
    }
  }

  void openCategorySelector() {
    final currentAd = (state as CreateAdInitial).ad;
    _lastAdBeforeFilter = currentAd;

    final categoriesWithSelection = _allCategories.map((cat) {
      return cat.copyWith(isSelected: currentAd.category?.id == cat.id);
    }).toList();

    emit(
      CreateAdCategorySelectorOpen(
        categoriesWithSelection,
        categoriesWithSelection.where((c) => c.isSelected).length,
      ),
    );
  }

  void selectCategory(int id) {
    if (state is CreateAdCategorySelectorOpen) {
      final current = state as CreateAdCategorySelectorOpen;

      final updated = current.categories.map((c) {
        if (c.id == id) {
          return c.copyWith(isSelected: !c.isSelected);
        } else {
          return c.copyWith(isSelected: false);
        }
      }).toList();

      final selectedCount = updated.where((c) => c.isSelected).length;

      emit(CreateAdCategorySelectorOpen(updated, selectedCount));
    }
  }

  void applyCategory() {
    if (state is CreateAdCategorySelectorOpen) {
      final current = state as CreateAdCategorySelectorOpen;
      final selected = current.categories.firstWhere(
        (c) => c.isSelected,
        orElse: () => CategoryEntity(id: 0, name: ''),
      );

      final prevAd = _lastAdBeforeFilter ?? const CreateAdEntity();

      emit(
        CreateAdInitial(
          prevAd.copyWith(category: selected.name.isEmpty ? null : selected),
        ),
      );

      _lastAdBeforeFilter = null;
    }
  }

  void openPhotoPicker() {}

  Future<void> pickFromCamera() async {
    if (state is! CreateAdInitial) return;
    final current = (state as CreateAdInitial).ad;
    if (current.imagePaths.length >= 5) return;

    final XFile? picked = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.rear,
    );

    if (picked != null) {
      final updatedPaths = [
        ...current.imagePaths,
        picked.path,
      ].take(5).toList();
      emit(CreateAdInitial(current.copyWith(imagePaths: updatedPaths)));
    }
  }

  Future<void> pickFromGallery() async {
    if (state is! CreateAdInitial) return;
    final current = (state as CreateAdInitial).ad;

    final picked = await _picker.pickMultiImage();
    if (picked.isNotEmpty) {
      final newPaths = picked.map((x) => x.path).toList();
      final updatedPaths = [
        ...current.imagePaths,
        ...newPaths,
      ].take(5).toList();
      emit(CreateAdInitial(current.copyWith(imagePaths: updatedPaths)));
    }
  }

  Future<String?> pickFromCameraTemp() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.rear,
    );
    return picked?.path;
  }

  Future<List<String>> pickFromGalleryTemp() async {
    final picked = await _picker.pickMultiImage();
    return picked.map((x) => x.path).toList();
  }

  void updatePhotos(List<String> paths) {
    if (state is CreateAdInitial) {
      final current = (state as CreateAdInitial).ad;
      emit(
        CreateAdInitial(current.copyWith(imagePaths: paths.take(5).toList())),
      );
    }
  }

  void removeImage(int index) {
    if (state is CreateAdInitial) {
      final current = (state as CreateAdInitial).ad;
      final updated = List<String>.from(current.imagePaths)..removeAt(index);
      emit(CreateAdInitial(current.copyWith(imagePaths: updated)));
    }
  }

  Future<void> publish() async {
    if (state is! CreateAdInitial) return;
    final ad = (state as CreateAdInitial).ad;

    if (ad.title.trim().isEmpty ||
        ad.imagePaths.isEmpty ||
        ad.category == null) {
      return;
    }

    emit(const CreateAdLoading());

    try {
      await createAdUseCase(ad);
      emit(const CreateAdSuccess());
    } catch (e) {
      emit(CreateAdError(e.toString()));
      // Restore state or stay in error to show dialog?
      // For now, allow retry by emitting Initial? No, Error state usually handled by listener.
    }
  }
}
