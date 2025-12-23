import 'package:talas_jarnama/features/search/domain/entities/filter_entity.dart';
import 'package:talas_jarnama/features/create_ad/domain/entities/create_ad_entity.dart';

abstract class CreateAdState {}

class CreateAdInitial extends CreateAdState {
  final CreateAdEntity ad;
  CreateAdInitial(this.ad);
}

class CreateAdLoading extends CreateAdState {}

class CreateAdSuccess extends CreateAdState {}

class CreateAdCategorySelectorOpen extends CreateAdState {
  final List<CategoryEntity> categories;
  final int selectedCount;
  CreateAdCategorySelectorOpen(this.categories, this.selectedCount);
}
