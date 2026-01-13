import 'package:freezed_annotation/freezed_annotation.dart';

part 'basket_entity.freezed.dart';

@freezed
abstract class BasketEntity with _$BasketEntity {
  const factory BasketEntity({
    required int id, // Announcement ID (used for navigation/removal)
    required int basketId, // The ID of the basket entry
    required String title,
    required String description,
    required String price,
    required String imageUrl,
    required String location,
    required String createdAt,
    String? userPhone,
  }) = _BasketEntity;
}
