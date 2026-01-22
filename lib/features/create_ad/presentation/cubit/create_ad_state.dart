import 'package:equatable/equatable.dart';

import '../../../search/domain/entities/filter_entity.dart';
import '../../domain/entities/create_ad_entity.dart';

abstract class CreateAdState extends Equatable {
  final CreateAdEntity ad;
  const CreateAdState(this.ad);

  @override
  List<Object?> get props => [ad];
}

class CreateAdInitial extends CreateAdState {
  const CreateAdInitial(super.ad);
}

class CreateAdCategorySelectorOpen extends CreateAdState {
  final List<CategoryEntity> categories;
  final int selectedCount;

  const CreateAdCategorySelectorOpen(
    super.ad,
    this.categories,
    this.selectedCount,
  );

  @override
  List<Object?> get props => [ad, categories, selectedCount];
}

class CreateAdLoading extends CreateAdState {
  const CreateAdLoading(super.ad);
}

class CreateAdSuccess extends CreateAdState {
  const CreateAdSuccess(super.ad);
}

class CreateAdError extends CreateAdState {
  final String message;

  const CreateAdError(super.ad, this.message);

  @override
  List<Object?> get props => [ad, message];
}
