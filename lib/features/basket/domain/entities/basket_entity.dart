import 'package:freezed_annotation/freezed_annotation.dart';

part 'basket_entity.freezed.dart';

@freezed
abstract class BasketEntity with _$BasketEntity {
  const factory BasketEntity({
    required int id,
    required int basketId,
    required String title,
    required String description,
    required String price,
    required String imageUrl,
    required String location,
    required String createdAt,
    String? userPhone,
  }) = _BasketEntity;
}
