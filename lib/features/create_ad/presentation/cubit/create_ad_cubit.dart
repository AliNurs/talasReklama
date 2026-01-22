import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talas_jarnama/features/create_ad/domain/entities/create_ad_entity.dart';

import '../../../search/domain/entities/filter_entity.dart';
import '../../../search/domain/usecases/get_categories_usecase.dart';
import '../../domain/usecases/create_ad_usecase.dart';
import 'create_ad_state.dart';

class CreateAdCubit extends Cubit<CreateAdState> {
  final CreateAdUseCase createAdUseCase;
  final GetCategoriesUseCase getCategoriesUseCase;
  final ImagePicker _picker = ImagePicker();

  List<CategoryEntity> _allCategories = [];

  CreateAdEntity? _lastAdBeforeFilter;

  CreateAdCubit({
    required this.createAdUseCase,
    required this.getCategoriesUseCase,
  }) : super(const CreateAdInitial(CreateAdEntity())) {
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      _allCategories = await getCategoriesUseCase();
    } catch (e) {
      // Можно добавить логику обработки ошибки загрузки категорий
    }
  }

  void updateTitle(String title) {
    final current = state.ad;
    emit(CreateAdInitial(current.copyWith(title: title)));
  }

  void updateDescription(String description) {
    final current = state.ad;
    emit(CreateAdInitial(current.copyWith(description: description)));
  }

  void updatePrice(String price) {
    final current = state.ad;
    emit(CreateAdInitial(current.copyWith(price: price, isNegotiable: false)));
  }

  Future<void> openCategorySelector() async {
    final currentAd = state.ad;
    _lastAdBeforeFilter = currentAd;

    if (_allCategories.isEmpty) {
      await _loadCategories();
    }

    final categoriesWithSelection = _allCategories.map((cat) {
      return cat.copyWith(isSelected: currentAd.category?.id == cat.id);
    }).toList();

    emit(
      CreateAdCategorySelectorOpen(
        currentAd,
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

      emit(CreateAdCategorySelectorOpen(state.ad, updated, selectedCount));
    }
  }

  void applyCategory() {
    if (state is CreateAdCategorySelectorOpen) {
      final current = state as CreateAdCategorySelectorOpen;
      final selected = current.categories.firstWhere(
        (c) => c.isSelected,
        orElse: () => CategoryEntity(id: 0, name: ''),
      );

      final prevAd = _lastAdBeforeFilter ?? state.ad;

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
    final current = state.ad;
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
    final current = state.ad;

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
    final current = state.ad;
    emit(CreateAdInitial(current.copyWith(imagePaths: paths.take(5).toList())));
  }

  void removeImage(int index) {
    final current = state.ad;
    final updated = List<String>.from(current.imagePaths)..removeAt(index);
    emit(CreateAdInitial(current.copyWith(imagePaths: updated)));
  }

  Future<void> publish() async {
    final ad = state.ad;

    if (ad.title.trim().isEmpty) {
      emit(CreateAdError(ad, 'Введите заголовок'));
      return;
    }
    if (ad.imagePaths.isEmpty) {
      emit(CreateAdError(ad, 'Добавьте хотя бы одно фото'));
      return;
    }
    if (ad.category == null) {
      emit(CreateAdError(ad, 'Выберите категорию'));
      return;
    }

    emit(CreateAdLoading(ad));

    try {
      await createAdUseCase(ad);
      emit(CreateAdSuccess(ad));
    } catch (e) {
      emit(CreateAdError(ad, e.toString()));
    }
  }
}
