import 'package:equatable/equatable.dart';
import 'package:talas_jarnama/features/details/domain/entities/ad_detail_entity.dart';

abstract class DetailsState extends Equatable {
  const DetailsState();

  @override
  List<Object?> get props => [];
}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}

class DetailsSuccess extends DetailsState {
  final AdDetailEntity ad;

  const DetailsSuccess(this.ad);

  @override
  List<Object?> get props => [ad];
}

class DetailsError extends DetailsState {
  final String message;

  const DetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
