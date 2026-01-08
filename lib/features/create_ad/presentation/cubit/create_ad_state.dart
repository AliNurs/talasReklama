import 'package:equatable/equatable.dart';

import '../../../search/domain/entities/filter_entity.dart';
import '../../domain/entities/create_ad_entity.dart';

abstract class CreateAdState extends Equatable {
  const CreateAdState();

  @override
  List<Object?> get props => [];
}

class CreateAdInitial extends CreateAdState {
  final CreateAdEntity ad;

  const CreateAdInitial(this.ad);

  @override
  List<Object?> get props => [ad];
}

class CreateAdCategorySelectorOpen extends CreateAdState {
  final List<CategoryEntity> categories;
  final int selectedCount;

  const CreateAdCategorySelectorOpen(this.categories, this.selectedCount);

  @override
  List<Object?> get props => [categories, selectedCount];
}

class CreateAdLoading extends CreateAdState {
  const CreateAdLoading();

  @override
  List<Object?> get props => [];
}

class CreateAdSuccess extends CreateAdState {
  const CreateAdSuccess();

  @override
  List<Object?> get props => [];
}

class CreateAdError extends CreateAdState {
  final String message;

  const CreateAdError(this.message);

  @override
  List<Object?> get props => [message];
}
